# ==================================================================================================
#  collaudo_msys.ps1 - COLLAUDO di tutti i database dei microprogetti MSYS (lo lancia COLLAUDO_MSYS.bat)
#  SOLO A 64 BIT: i database con codice a 32 bit (Declare senza PtrSafe) sono ESCLUSI dal collaudo:
#  non si compilano, compaiono in una sezione a parte del report.
#  LAVORA SOLO SU COPIE in %TEMP%\MSYS_COLLAUDO: i database veri non vengono aperti da Access.
#  Nelle copie: tolta la form di avvio (StartupForm) e rinominata la macro AutoExec, cosi' non parte niente.
#  Per ogni database controlla:
#    #01# collegamenti   tabelle collegate e quante puntano a un file che non esiste
#    #02# riferimenti    riferimenti VBA mancanti (IsBroken)
#    #03# 64 bit         righe Declare senza PtrSafe fuori dai blocchi #If VBA7/Win64 ... #Else
#    #04# compilazione   Debug > Compila: esito e, se fallisce, messaggio, modulo e riga
#    #05# dimensione     KB del file e KB dopo la compattazione (fatta su una copia)
#  Risultato: MDB\INPUTS\collaudo.json  e  MASTER_PLAN\MSYS_03_COLLAUDO.md (poi genera_master_plan.py fa l'html)
#  Uso: powershell -File collaudo_msys.ps1 [-Solo "TB12"]   (-Solo = filtro sul percorso, facoltativo)
# ==================================================================================================
param([string]$Solo = "")

$ErrorActionPreference = "Stop"
$BASE  = Split-Path -Parent $PSScriptRoot                  # MSys_AA_PROJECT_E_MASTER_PLAN
$MSYS  = Split-Path -Parent (Split-Path -Parent $BASE)     # MSYS (BASE = MSys_DEF_MSYS_PROJECT, poi 00_PROGETTO_MASTER_PLAN)
$TMP   = Join-Path $env:TEMP "MSYS_COLLAUDO"
$JSON  = Join-Path $BASE "MDB\INPUTS\collaudo.json"
$FILE_MD = Join-Path $BASE "MASTER_PLAN\MSYS_03_COLLAUDO.md"
$TIMEOUT_S = 150

# la trascrizione in 08_BAT la fa collaudo_completo.ps1 (copre anche struttura e pagine html)
function Passo([string]$msg) { Write-Host ('    PASSO ' + (Get-Date -Format 'HH:mm:ss.fff') + '  ' + $msg) }
Write-Host ('COLLAUDO MSYS - ' + (Get-Date -Format 'dd/MM/yyyy HH:mm:ss'))
Write-Host ('Ambiente: 64bit=' + [Environment]::Is64BitProcess + ', PowerShell ' + $PSVersionTable.PSVersion + ', utente ' + $env:USERNAME + ', exe ' + (Get-Command powershell -ErrorAction SilentlyContinue).Source)

Add-Type @"
using System; using System.Text; using System.Runtime.InteropServices; using System.Collections.Generic;
public class WCollaudo {
 public delegate bool EP(IntPtr h, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumWindows(EP f, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr p, EP f, IntPtr l);
 [DllImport("user32.dll")] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint p);
 [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
 public static List<string> LeggiEChiudi(uint pid){ var r=new List<string>();
  EnumWindows((h,l)=>{ uint p; GetWindowThreadProcessId(h,out p); var c=new StringBuilder(256); GetClassName(h,c,256);
   if(p==pid && c.ToString()=="#32770"){ EnumChildWindows(h,(ch,l2)=>{var t=new StringBuilder(2048); GetWindowText(ch,t,2048); if(t.Length>0) r.Add(t.ToString()); return true;},IntPtr.Zero); PostMessage(h,0x0010,IntPtr.Zero,IntPtr.Zero);} return true;},IntPtr.Zero); return r; }
 public static uint Pid(IntPtr hwnd){ uint p; GetWindowThreadProcessId(hwnd,out p); return p; }
}
"@

function Rilascia($o) { if ($o) { try { [void][Runtime.InteropServices.Marshal]::ReleaseComObject($o) } catch {} } }

# --- elenco dei database (esclusi backup, copie OLD, salvataggi, copie UFFICIO) ---------------------
$dbs = Get-ChildItem $MSYS -Recurse -Include *.mdb, *.accdb -File |
    Where-Object { $_.FullName -notmatch '\\(06_SALVATAGGI|BACKUP[^\\]*|OLD[^\\]*|AA_[^\\]*)\\|_BACKUP_|_\d{4}_\d{2}_\d{2}\\' -and $_.Name -notmatch '_OLD|UFFICIO|BACKUP|^~' } |
    Where-Object { $Solo -eq "" -or $_.FullName -like "*$Solo*" } | Sort-Object FullName

New-Item -ItemType Directory -Force $TMP | Out-Null
$risultati = @()
Passo ('cartella MSYS: ' + $MSYS + ' - database da collaudare: ' + @($dbs).Count + ' (copie in ' + $TMP + ')')
if (@($dbs).Count -eq 0) { Write-Host "ERRORE: nessun database trovato sotto $MSYS. Il collaudo si ferma, nessun risultato scritto."; exit 2 }
Passo 'creo oggetto DAO (DBEngine.120, poi .36, poi .35)'
$dao = $null; $daoNome = ''
foreach ($nomeDao in 'DAO.DBEngine.120', 'DAO.DBEngine.36', 'DAO.DBEngine.35') {
    try { $dao = New-Object -ComObject $nomeDao; $daoNome = $nomeDao; break } catch { }
}
if (-not $dao) { Write-Host 'ERRORE: nessun motore DAO registrato su questo PC (provati DBEngine.120, .36, .35).'; exit 3 }
Passo ('motore ' + $daoNome + ' versione ' + $dao.Version)

foreach ($f in $dbs) {
    $rel = $f.FullName.Substring($MSYS.Length + 1)
    Write-Host ("--- " + $rel)
    Passo ('copia in ' + $TMP)
    $r = [ordered]@{ database = $rel; kb = [int]($f.Length / 1KB); kb_compattato = 0; collegate = 0; collegamenti_rotti = @(); riferimenti_rotti = @();
                     declare_senza_ptrsafe = @(); compila = "?"; errore = ""; modulo = ""; riga = ""; note = "" }
    $copia = Join-Path $TMP ($f.Name)
    try { Copy-Item $f.FullName $copia -Force } catch { $r.compila = "NON COPIATO"; $r.note = $_.Exception.Message; $risultati += [pscustomobject]$r; continue }

    # #01# collegamenti + preparazione della copia (DAO, senza Access) ------------------------------
    $autoexec = $false
    try {
        $db = $dao.OpenDatabase($copia)
        foreach ($td in $db.TableDefs) {
            $c = $td.Connect
            if ($c -and $c -match 'DATABASE=([^;]+)') {
                $r.collegate++
                $p = $Matches[1]
                if (-not (Test-Path -LiteralPath $p)) { $r.collegamenti_rotti += ($td.Name + " -> " + $p) }
            }
        }
        try { $db.Properties.Delete("StartupForm") } catch {}
        foreach ($d in $db.Containers.Item("Scripts").Documents) { if ($d.Name -eq "AutoExec") { $autoexec = $true } }
        $db.Close(); Rilascia $db
        # #05# dimensione e spazio recuperabile con la compattazione (su una seconda copia)
        $cmp = $copia + ".compattato" + $f.Extension
        Remove-Item $cmp -Force -ErrorAction SilentlyContinue
        $dao.CompactDatabase($copia, $cmp)
        $r.kb_compattato = [int]((Get-Item $cmp).Length / 1KB)
        Remove-Item $cmp -Force -ErrorAction SilentlyContinue
    } catch { $r.note = "DAO: " + $_.Exception.Message }

    # #02#-#04# in Access, con un controllo di tempo che chiude SOLO il processo aperto qui ---------
    $acc = $null; $procId = 0; $guardia = $null
    Passo ('apro la copia in Access (collegamenti trovati: ' + $r.collegate + ', AutoExec: ' + $autoexec + ')')
    try {
        if ($autoexec) {
            $a0 = New-Object -ComObject Access.Application; $a0.AutomationSecurity = 3
            $a0.OpenCurrentDatabase($copia); $a0.DoCmd.Rename("AutoExec_COLLAUDO_OFF", 4, "AutoExec")
            $a0.CloseCurrentDatabase(); $a0.Quit(); Rilascia $a0
            $r.note += " AutoExec disattivata nella copia."
        }
        $acc = New-Object -ComObject Access.Application
        $acc.AutomationSecurity = 1
        $procId = [WCollaudo]::Pid([IntPtr]$acc.hWndAccessApp())
        $guardia = Start-Job -ScriptBlock { param($p, $s) Start-Sleep $s; Stop-Process -Id $p -Force -ErrorAction SilentlyContinue } -ArgumentList $procId, $TIMEOUT_S
        $acc.OpenCurrentDatabase($copia)

        foreach ($ref in $acc.References) { if ($ref.IsBroken) { $r.riferimenti_rotti += ("" + $ref.Name + " " + $ref.FullPath) } }

        foreach ($comp in $acc.VBE.ActiveVBProject.VBComponents) {
            $cm = $comp.CodeModule; $n = $cm.CountOfLines; if ($n -eq 0) { continue }
            $righe = $cm.Lines(1, $n) -split "`r`n"; $salta = $false
            for ($i = 0; $i -lt $righe.Count; $i++) {
                $t = $righe[$i].Trim()
                if ($t -match '^#If\s') { $salta = $false; continue }
                if ($t -match '^#Else') { $salta = $true; continue }
                if ($t -match '^#End If') { $salta = $false; continue }
                if (-not $salta -and $t -match '^(Public\s+|Private\s+)?Declare\s' -and $t -notmatch '\bPtrSafe\b') {
                    $r.declare_senza_ptrsafe += ($comp.Name + " riga " + ($i + 1))
                }
            }
        }

        if ($r.declare_senza_ptrsafe.Count -gt 0) {
            $r.compila = "ESCLUSO 32 BIT"
            Passo ('escluso dal collaudo a 64 bit: codice a 32 bit (' + $r.declare_senza_ptrsafe.Count + ' Declare senza PtrSafe)')
        } else {
        Passo 'compilo (Debug > Compila)'
        try { $acc.RunCommand(126) } catch {}
        if ($acc.IsCompiled) { $r.compila = "OK" }
        else {
            $r.compila = "ERRORE"
            $rsp = [powershell]::Create().AddScript({ param($a) $a.VBE.CommandBars.FindControl(1, 578).Execute() }).AddArgument($acc)
            $h = $rsp.BeginInvoke()
            $testo = @()
            for ($k = 0; $k -lt 20 -and $testo.Count -eq 0; $k++) { Start-Sleep -Milliseconds 700; $testo = [WCollaudo]::LeggiEChiudi($procId) }
            $r.errore = (($testo | Where-Object { $_ -ne "OK" -and $_ -ne "?" -and $_ -ne "Guida" }) -join " ").Trim()
            Start-Sleep -Milliseconds 800
            try {
                $pane = $acc.VBE.ActiveCodePane
                $sl = 0; $sc = 0; $el = 0; $ec = 0; $pane.GetSelection([ref]$sl, [ref]$sc, [ref]$el, [ref]$ec)
                $r.modulo = $pane.CodeModule.Parent.Name
                $r.riga = ("" + $sl + ": " + $pane.CodeModule.Lines($sl, 1).Trim())
            } catch {}
        }
        }
        $acc.CloseCurrentDatabase(); $acc.Quit()
    } catch {
        $r.compila = if ($r.compila -eq "?") { "NON APERTO" } else { $r.compila }
        $r.note += " " + $_.Exception.Message
    } finally {
        Rilascia $acc
        if ($guardia) { Stop-Job $guardia -ErrorAction SilentlyContinue; Remove-Job $guardia -Force -ErrorAction SilentlyContinue }
        if ($procId -gt 0) { Start-Sleep -Milliseconds 500; Stop-Process -Id $procId -Force -ErrorAction SilentlyContinue }
        Remove-Item $copia -Force -ErrorAction SilentlyContinue
    }
    Write-Host ("    compila=" + $r.compila + "  collegate=" + $r.collegate + "  rotti=" + $r.collegamenti_rotti.Count +
                "  riferimenti rotti=" + $r.riferimenti_rotti.Count + "  Declare senza PtrSafe=" + $r.declare_senza_ptrsafe.Count)
    $risultati += [pscustomobject]$r
}
Rilascia $dao

# --- risultato: json + md --------------------------------------------------------------------------
$ora = Get-Date -Format "dd/MM/yyyy HH:mm"
New-Item -ItemType Directory -Force (Split-Path $JSON) | Out-Null
[IO.File]::WriteAllText($JSON, ($risultati | ConvertTo-Json -Depth 4), (New-Object Text.UTF8Encoding $false))

$ok = @($risultati | Where-Object { $_.compila -eq "OK" -and $_.collegamenti_rotti.Count -eq 0 -and $_.riferimenti_rotti.Count -eq 0 -and $_.declare_senza_ptrsafe.Count -eq 0 }).Count
$esclusi = @($risultati | Where-Object { $_.compila -eq "ESCLUSO 32 BIT" }).Count
$testati = $risultati.Count - $esclusi
$sb = New-Object Text.StringBuilder
[void]$sb.AppendLine("# Collaudo dei microprogetti MSYS")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("> File GENERATO da ``STRUMENTI\collaudo_msys.ps1`` il $ora" + $(if ($Solo) { " (solo: $Solo)" } else { "" }) + ": non modificarlo a mano.")
[void]$sb.AppendLine("> Per rifarlo: ``COLLAUDO_MSYS.bat``. Lavora su copie in %TEMP%: i database veri non vengono aperti. Il master plan e' in [MSYS_00_MASTER_PLAN](MSYS_00_MASTER_PLAN.md).")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("**Collaudo a 64 bit - database senza problemi: $ok su $testati.** Esclusi perche' a 32 bit (non collaudati, vedi sotto): $esclusi.** Spazio: $(($risultati | Measure-Object kb -Sum).Sum) KB, dopo la compattazione $(($risultati | Measure-Object kb_compattato -Sum).Sum) KB.")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| Database | Compila | Collegate | Collegamenti rotti | Riferimenti rotti | Declare senza PtrSafe | KB | KB compattato |")
[void]$sb.AppendLine("|---|---|---|---|---|---|---|---|")
foreach ($x in $risultati) {
    $c = if ($x.compila -eq "OK") { "OK" } else { "**" + $x.compila + "**" }
    [void]$sb.AppendLine("| ``$($x.database)`` | $c | $($x.collegate) | $($x.collegamenti_rotti.Count) | $($x.riferimenti_rotti.Count) | $($x.declare_senza_ptrsafe.Count) | $($x.kb) | $($x.kb_compattato) |")
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## Dettaglio dei problemi")
[void]$sb.AppendLine("")
$nessuno = $true
foreach ($x in $risultati) {
    $righe = @()
    if ($x.compila -eq "ESCLUSO 32 BIT") { $righe += "- Escluso dal collaudo a 64 bit: codice a 32 bit (Declare senza PtrSafe), non compilato" }
    elseif ($x.compila -ne "OK") { $righe += "- Compilazione: **$($x.compila)** $($x.errore)" + $(if ($x.modulo) { " - modulo ``$($x.modulo)``, riga ``$($x.riga.Replace('|','\|'))``" } else { "" }) }
    foreach ($y in $x.collegamenti_rotti) { $righe += "- Collegamento rotto: ``$y``" }
    foreach ($y in $x.riferimenti_rotti) { $righe += "- Riferimento VBA mancante: ``$y``" }
    foreach ($y in $x.declare_senza_ptrsafe) { $righe += "- Declare senza PtrSafe: ``$y``" }
    if ($x.note.Trim()) { $righe += "- Nota: $($x.note.Trim())" }
    if ($righe.Count -gt 0) { $nessuno = $false; [void]$sb.AppendLine("### $($x.database)"); [void]$sb.AppendLine(""); $righe | ForEach-Object { [void]$sb.AppendLine($_) }; [void]$sb.AppendLine("") }
}
if ($nessuno) { [void]$sb.AppendLine("Nessun problema.") }
[IO.File]::WriteAllText($FILE_MD, $sb.ToString(), (New-Object Text.UTF8Encoding $false))
$tot = ($risultati | Measure-Object kb -Sum).Sum; $totc = ($risultati | Measure-Object kb_compattato -Sum).Sum
Write-Host ""
Write-Host "Spazio totale: $tot KB, dopo la compattazione: $totc KB"
Write-Host "Database senza problemi: $ok su $($risultati.Count)"
Write-Host "Risultato: $FILE_MD"
if ($ok -eq $risultati.Count) { $giud = 'ESITO BUONO: tutti i database collaudati senza problemi.' }
else { $giud = 'ESITO CON PROBLEMI: ' + ($risultati.Count - $ok) + ' database da controllare, vedere MSYS_03_COLLAUDO.md.' }
Write-Host $giud
