# AGGIORNA_TUTTO.ps1
# Aggiornamento collettivo di tutto MSYS da una sola posizione. Lo richiama AGGIORNA_TUTTO.bat.
#
# AZIONI (-Azione):
#   STATO       : per ogni repository, branch, modifiche locali, commit avanti/indietro (solo lettura)
#   PULL        : git pull --ff-only su tutti i repository (mai forzato, mai con merge automatico)
#   MANIFESTI   : rigenera il manifest hash del luogo (05_HASH)
#   MASTERPLAN  : aggiorna la sezione generata di ogni master plan di microprogetto
#   PUSH        : invia SOLO i repository con commit pendenti, dopo conferma digitando SI
#
# -Luogo UFFICIO|CASA e' richiesto per MANIFESTI.
# -Conferma (PUSH e COMMIT): ANTEPRIMA = mostra l'elenco e non fa nulla; SI = esegue senza chiedere
#   (il SI lo chiede il navigatore, che registra l'output nel log); vuoto = chiede SI qui, come prima.

param(
    [Parameter(Mandatory = $true)][ValidateSet('STATO', 'PULL', 'MANIFESTI', 'MASTERPLAN', 'PUSH', 'COMMIT')][string]$Azione,
    [ValidateSet('UFFICIO', 'CASA')][string]$Luogo = '',
    [string]$Messaggio = '',
    [ValidateSet('', 'ANTEPRIMA', 'SI')][string]$Conferma = ''
)

$ErrorActionPreference = 'Continue'
# Evita che git chieda credenziali e blocchi lo script (es. MSys_TB06_MENU)
$env:GIT_TERMINAL_PROMPT = '0'
$strumenti = $PSScriptRoot
$root = (Resolve-Path -LiteralPath (Join-Path $strumenti '..\..\..')).Path

function Get-Repository {
    Get-ChildItem -Path $root -Recurse -Force -Directory -Filter .git -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch 'BACKUP_|06_SALVATAGGI|AA_SALVATAGGI' } |
        ForEach-Object { Split-Path -Parent $_.FullName } | Sort-Object
}
function Get-Relativo([string]$p) { $p.Replace($root + '\', '') }

function Invoke-Stato {
    foreach ($r in Get-Repository) {
        git -C $r fetch --quiet origin 2>$null | Out-Null
        $branch = (git -C $r rev-parse --abbrev-ref HEAD 2>$null)
        $locali = @(git -C $r status --porcelain 2>$null).Count
        $avanti = 0; $indietro = 0
        if ((git -C $r rev-parse --verify --quiet '@{u}') ) {
            $c = (git -C $r rev-list --left-right --count '@{u}...HEAD' 2>$null) -split '\s+'
            $indietro = [int]$c[0]; $avanti = [int]$c[1]
        }
        "{0,-46} branch={1,-8} modifiche_locali={2,-3} avanti={3,-3} indietro={4}" -f (Get-Relativo $r), $branch, $locali, $avanti, $indietro
    }
}

function Invoke-Backup([string]$r, [string]$name) {
    # Salva in un branch backup_AAAA_MM_GG_HHmmss tutto cio' che e' solo locale (commit e modifiche).
    # Restituisce $true se il repository e' al sicuro, $false se non si puo' procedere (nulla viene forzato).
    $branch = (git -C $r rev-parse --abbrev-ref HEAD 2>$null)
    if (-not $branch -or $branch -eq 'HEAD') { return $false }
    $dirty = @(git -C $r status --porcelain 2>$null).Count -gt 0
    $avanti = 0
    if (git -C $r rev-parse --verify --quiet '@{u}' 2>$null) {
        $avanti = [int](git -C $r rev-list --count '@{u}..HEAD' 2>$null)
    }
    if (-not $dirty -and $avanti -eq 0) { return $true }
    # il branch nasce dal HEAD attuale e porta con se' le modifiche non committate
    git -C $r switch -c $name 2>$null | Out-Null
    if ($LASTEXITCODE -ne 0) { return $false }
    if ($dirty) {
        git -C $r add -A 2>$null | Out-Null
        git -C $r commit -q -m "BACKUP automatico prima del pull $name" 2>$null | Out-Null
        if ($LASTEXITCODE -ne 0) { git -C $r switch $branch 2>$null | Out-Null; return $false }
    }
    git -C $r switch $branch 2>$null | Out-Null
    if ($LASTEXITCODE -ne 0) { return $false }
    # il backup contiene tutto: il ramo principale si riallinea a GitHub
    if ($avanti -gt 0) {
        git -C $r reset -q --hard '@{u}' 2>$null | Out-Null
        if ($LASTEXITCODE -ne 0) { return $false }
    }
    return $true
}

function Remove-OldBackup([string]$r) {
    # tiene solo gli ultimi 5 branch backup_ (i nomi con data sono in ordine cronologico)
    $names = @(git -C $r for-each-ref --sort=-refname --format='%(refname:short)' 'refs/heads/backup_*')
    if ($names.Count -gt 5) {
        foreach ($n in $names[5..($names.Count - 1)]) { git -C $r branch -D $n 2>$null | Out-Null }
    }
}

function Invoke-Pull {
    $ok = 0; $ko = @()
    $stamp = Get-Date -Format 'yyyy_MM_dd_HHmmss'
    foreach ($r in Get-Repository) {
        if (-not (Invoke-Backup $r ('backup_' + $stamp))) {
            $ko += (Get-Relativo $r)
            Write-Output ("NON AGGIORNATO {0}: backup non riuscito, nessuna modifica fatta" -f (Get-Relativo $r))
            continue
        }
        $out = (git -C $r pull --ff-only 2>&1) -join ' '
        if ($LASTEXITCODE -eq 0) { $ok++ } else { $ko += (Get-Relativo $r); Write-Output ("NON AGGIORNATO {0}: {1}" -f (Get-Relativo $r), $out.Substring(0, [Math]::Min(200, $out.Length))) }
        Remove-OldBackup $r
    }
    Write-Output "Pull riusciti: $ok   non riusciti: $($ko.Count)"
    if ($ko.Count -gt 0) { Write-Output "Da risolvere a mano (nessun forzamento): $($ko -join ', ')" }
}

function Invoke-Manifesti {
    if ($Luogo -eq '') { Write-Output 'Manca -Luogo (UFFICIO o CASA).'; return }
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $root '05_HASH\GENERA_MANIFEST_HASH.ps1') -Luogo $Luogo
}

function Invoke-MasterPlan {
    $micro = Get-ChildItem -Path $root -Recurse -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match '^(?i)MSys_[A-Z]{2}\d{2}' -and $_.FullName -notmatch 'BACKUP_|06_SALVATAGGI|AA_SALVATAGGI' -and (Test-Path -LiteralPath (Join-Path $_.FullName 'OBJECT')) }
    # log salvato nel livello 20 (20_LOG), aperto a fine rigenerazione con il riepilogo
    $adesso = Get-Date
    New-Item -ItemType Directory -Force -Path (Join-Path $root '20_LOG') | Out-Null
    $logPath = Join-Path $root ('20_LOG\LOG_RICOSTRUZIONE_MICRO_' + $adesso.ToString('yyyy-MM-dd_HHmmss') + '.txt')
    $righe = New-Object System.Collections.Generic.List[string]
    $righe.Add('RICOSTRUZIONE MASTER PLAN MICROPROGETTI - ' + $adesso.ToString('dd/MM/yyyy HH:mm:ss'))
    # da un processo a 32 bit (es. cmd lanciato da Total Commander) il DAO a 120 non e' visibile:
    # si usa il PowerShell a 64 bit tramite Sysnative, se esiste
    $psMaster = 'powershell'
    $sysnative = Join-Path $env:WINDIR 'Sysnative\WindowsPowerShell\v1.0\powershell.exe'
    if (-not [Environment]::Is64BitProcess -and (Test-Path -LiteralPath $sysnative)) { $psMaster = $sysnative }
    $righe.Add('PowerShell usato per la rigenerazione: ' + $psMaster)
    $righe.Add('Ambiente di chi lancia: 64bit=' + [Environment]::Is64BitProcess + ', PowerShell ' + $PSVersionTable.PSVersion + ', utente ' + $env:USERNAME + ', padre=' + (Get-Process -Id (Get-CimInstance Win32_Process -Filter "ProcessId=$PID").ParentProcessId -ErrorAction SilentlyContinue).ProcessName)
    $righe.Add('')
    $nOk = 0; $nSaltati = 0; $nErrori = 0
    foreach ($m in $micro) {
        # fino a 3 tentativi se fallisce (codice diverso da 0 e da 3): lo script e' idempotente
        $tentativi = 0
        do {
            $tentativi++
            $esito = & $psMaster -NoProfile -ExecutionPolicy Bypass -File (Join-Path $strumenti 'GENERA_MASTER_PLAN_GENERICO.ps1') -MicroDir $m.FullName 2>&1
            $codice = $LASTEXITCODE
        } while ($codice -ne 0 -and $codice -ne 3 -and $tentativi -lt 3)
        if ($tentativi -gt 1) { $righe.Add("    tentativi eseguiti: $tentativi") }
        if ($codice -eq 0) { $etichetta = 'OK'; $nOk++ }
        elseif ($codice -eq 3) { $etichetta = 'SALTATO'; $nSaltati++ }
        else { $etichetta = 'ERRORE'; $nErrori++ }
        $testo = ($esito | Out-String).Trim()
        $riga = ("[{0}] {1}  (codice {2})" -f $etichetta, (Get-Relativo $m.FullName), $codice)
        Write-Output $riga
        $righe.Add($riga)
        foreach ($r in ($testo -split "`r?`n")) { if ($r.Trim() -ne '') { $righe.Add('    ' + $r.TrimEnd()) } }
    }
    $righe.Add('')
    $righe.Add('RIEPILOGO: aggiornati ' + $nOk + ', saltati ' + $nSaltati + ', errori ' + $nErrori)
    if ($nErrori -gt 0) { $giudizio = 'ESITO CON ERRORI: controllare le righe ERRORE prima di proseguire.' }
    elseif ($nSaltati -gt 0) { $giudizio = 'ESITO PARZIALE: nessun errore, ma ' + $nSaltati + ' microprogetti saltati (manca il master plan in OBJECT\MASTER_PLAN o il database). Vedere le righe SALTATO.' }
    else { $giudizio = 'ESITO BUONO: tutti i microprogetti aggiornati, nessun errore.' }
    $righe.Add($giudizio)
    Set-Content -LiteralPath $logPath -Value $righe -Encoding UTF8
    Write-Output ''
    Write-Output ('RIEPILOGO: aggiornati ' + $nOk + ', saltati ' + $nSaltati + ', errori ' + $nErrori)
    Write-Output $giudizio
    Write-Output ('Log: ' + $logPath)
    Start-Process notepad.exe -ArgumentList ('"' + $logPath + '"')
}

function Invoke-Push {
    $daInviare = @()
    foreach ($r in Get-Repository) {
        git -C $r fetch --quiet origin 2>$null | Out-Null
        if (-not (git -C $r rev-parse --verify --quiet '@{u}')) { continue }
        $c = (git -C $r rev-list --left-right --count '@{u}...HEAD' 2>$null) -split '\s+'
        $indietro = [int]$c[0]; $avanti = [int]$c[1]
        if ($avanti -gt 0 -and $indietro -eq 0) { $daInviare += [pscustomobject]@{ Repo = $r; Avanti = $avanti } }
        elseif ($avanti -gt 0 -and $indietro -gt 0) { Write-Output ("SALTATO {0}: divergente (avanti {1}, indietro {2}), serve un pull prima" -f (Get-Relativo $r), $avanti, $indietro) }
    }
    if ($daInviare.Count -eq 0) { Write-Output 'Nessun repository con commit da inviare.'; return }
    Write-Output 'Repository che verranno inviati su GitHub (solo con commit pendenti e senza divergenza):'
    foreach ($x in $daInviare) { Write-Output ("  {0}  ({1} commit)" -f (Get-Relativo $x.Repo), $x.Avanti) }
    if ($Conferma -ceq 'ANTEPRIMA') { Write-Output 'ANTEPRIMA: nessun repository inviato.'; return }
    if ($Conferma -ceq 'SI') { $conferma = 'SI' } else { $conferma = Read-Host 'Per inviare tutti questi repository digita SI (qualsiasi altra risposta annulla)' }
    if ($conferma -cne 'SI') { Write-Output 'Push annullato. Nessun repository inviato.'; return }
    $ok = 0; $ko = 0
    foreach ($x in $daInviare) {
        git -C $x.Repo push origin HEAD 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) { $ok++; Write-Output ("INVIATO {0}" -f (Get-Relativo $x.Repo)) }
        else { $ko++; Write-Output ("ERRORE {0}" -f (Get-Relativo $x.Repo)) }
    }
    Write-Output "Push riusciti: $ok   errori: $ko"
}

# COMMIT: solo locale, nessun push. Committa i repository con modifiche locali, dopo conferma SI.
function Invoke-Commit {
    if ($Messaggio -eq '') { Write-Output 'Manca -Messaggio: il messaggio del commit e'' obbligatorio.'; return }
    $daCommittare = @()
    foreach ($r in Get-Repository) {
        $locali = @(git -C $r status --porcelain 2>$null).Count
        if ($locali -gt 0) { $daCommittare += [pscustomobject]@{ Repo = $r; Modifiche = $locali } }
    }
    if ($daCommittare.Count -eq 0) { Write-Output 'Nessuna modifica locale da committare.'; return }
    Write-Output 'Repository con modifiche locali (commit solo locale, nessun push):'
    foreach ($x in $daCommittare) { Write-Output ("  {0}  ({1} voci)" -f (Get-Relativo $x.Repo), $x.Modifiche) }
    Write-Output ("Messaggio del commit: {0}" -f $Messaggio)
    if ($Conferma -ceq 'ANTEPRIMA') { Write-Output 'ANTEPRIMA: nessun repository committato.'; return }
    if ($Conferma -ceq 'SI') { $conferma = 'SI' } else { $conferma = Read-Host 'Per committare tutti questi repository digita SI (qualsiasi altra risposta annulla)' }
    if ($conferma -cne 'SI') { Write-Output 'Commit annullato. Nessun repository committato.'; return }
    $ok = 0; $ko = 0
    foreach ($x in $daCommittare) {
        # mai database, log, backup o archivi: restano fuori da GitHub (regola R7 / #08)
        git -C $x.Repo add -A -- . ':(exclude)*.mdb' ':(exclude)*.ldb' ':(exclude)*.laccdb' ':(exclude)*.7z' ':(exclude)*.zip' ':(exclude)*/MDB/*' ':(exclude)*/LOGS/*' ':(exclude)*BACKUP_*' ':(exclude)*AA_SALVATAGGI*' 2>&1 | Out-Null
        $vietati = @(git -C $x.Repo diff --cached --name-only | Where-Object { $_ -match '\.(mdb|ldb|laccdb|7z|zip)$|(^|/)(MDB|LOGS|AA_SALVATAGGI)/|BACKUP_' })
        if ($vietati.Count -gt 0) {
            git -C $x.Repo reset -q 2>&1 | Out-Null
            $ko++; Write-Output ("ERRORE {0}: file vietati in staging, commit annullato: {1}" -f (Get-Relativo $x.Repo), ($vietati -join ', '))
            continue
        }
        if (@(git -C $x.Repo diff --cached --name-only).Count -eq 0) { Write-Output ("NIENTE DA COMMITTARE {0}" -f (Get-Relativo $x.Repo)); continue }
        git -C $x.Repo commit -m $Messaggio 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) { $ok++; Write-Output ("COMMITTATO {0}" -f (Get-Relativo $x.Repo)) }
        else { $ko++; Write-Output ("ERRORE {0}" -f (Get-Relativo $x.Repo)) }
    }
    Write-Output "Commit riusciti: $ok   errori: $ko"
}

switch ($Azione) {
    'STATO'      { Invoke-Stato }
    'PULL'       { Invoke-Pull }
    'MANIFESTI'  { Invoke-Manifesti }
    'MASTERPLAN' { Invoke-MasterPlan }
    'PUSH'       { Invoke-Push }
    'COMMIT'     { Invoke-Commit }
}

# la pagina GitHub del master plan si aggiorna dopo ogni azione git, anche push e pull
if ($Azione -in @('STATO', 'PULL', 'COMMIT', 'PUSH') -and $Conferma -cne 'ANTEPRIMA') {
    try { & (Join-Path $strumenti 'genera_github_msys.ps1') } catch { Write-Output ('Pagina GitHub non aggiornata: ' + $_.Exception.Message) }
    try { & py -3 (Join-Path $strumenti 'genera_master_plan.py') | Out-Null; & py -3 (Join-Path $strumenti 'menu_msys.py') | Out-Null } catch { }
}
