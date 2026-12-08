# ==================================================================================================
#  ricollega_in_msys.ps1 - riporta DENTRO MSYS le tabelle collegate che puntano fuori (es. vecchia MSYS_OGGETTI)
#  Uso:  powershell -File ricollega_in_msys.ps1 -Database "MSYS_ATTIVA_GEST_OGGETTI.mdb"            (solo prova)
#        powershell -File ricollega_in_msys.ps1 -Database "MSYS_ATTIVA_GEST_OGGETTI.mdb" -Applica   (ricollega)
#  Regola: si ricollega SOLO se dentro MSYS esiste un database con lo stesso nome di file che contiene la stessa
#  tabella come tabella LOCALE e con lo stesso numero di righe. Tutto il resto viene solo segnalato.
#  Con -Applica: prima la copia di sicurezza in <MDB>\BACKUP_CLAUDE_<data>_RICOLLEGA_IN_MSYS\, poi RefreshLink.
#  Access deve essere chiuso su quel database.
# ==================================================================================================
param([Parameter(Mandatory = $true)][string]$Database, [switch]$Applica)
$ErrorActionPreference = "Stop"
$BASE = Split-Path -Parent $PSScriptRoot
$MSYS = Split-Path -Parent $BASE
$dao  = New-Object -ComObject DAO.DBEngine.120

$tutti = Get-ChildItem $MSYS -Recurse -Include *.mdb, *.accdb -File |
    Where-Object { $_.FullName -notmatch '\\(BACKUP[^\\]*|OLD[^\\]*|AA_[^\\]*)\\' -and $_.Name -notmatch '_OLD|UFFICIO|^~' }
$bersaglio = @($tutti | Where-Object { $_.Name -ieq $Database -or $_.FullName -like "*$Database" })
if ($bersaglio.Count -ne 1) { throw "Database non trovato o ambiguo: $Database ($($bersaglio.Count))" }
$file = $bersaglio[0].FullName
$perNome = @{}; foreach ($f in $tutti) { $k = $f.Name.ToLower(); if (-not $perNome[$k]) { $perNome[$k] = @() }; $perNome[$k] += $f.FullName }

function RigheLocale($percorso, $tabella) {
    $d = $dao.OpenDatabase($percorso, $false, $true)
    try { $td = $d.TableDefs.Item($tabella); if ($td.Connect) { return $null }
          return $d.OpenRecordset("SELECT Count(*) FROM [" + $tabella + "]").Fields.Item(0).Value }
    catch { return $null } finally { $d.Close() }
}

if ($Applica) {
    $bk = Join-Path (Split-Path $file) ("BACKUP_CLAUDE_" + (Get-Date -Format "yyyy_MM_dd_HH_mm_ss") + "_RICOLLEGA_IN_MSYS")
    New-Item -ItemType Directory -Force $bk | Out-Null; Copy-Item $file $bk; "Backup: $bk"
}
$db = $dao.OpenDatabase($file, $false, (-not $Applica))
$ok = 0; $no = 0
foreach ($t in @($db.TableDefs)) {
    if ($t.Connect -notmatch 'DATABASE=([^;]+)') { continue }
    $vecchio = $Matches[1]
    if ($vecchio.StartsWith($MSYS + "\", [StringComparison]::OrdinalIgnoreCase)) { continue }
    $src = $t.SourceTableName
    $nv = if (Test-Path -LiteralPath $vecchio) { RigheLocale $vecchio $src } else { $null }
    $nuovo = $null
    foreach ($c in @($perNome[[IO.Path]::GetFileName($vecchio).ToLower()])) {
        if (-not $c) { continue }
        $nn = RigheLocale $c $src
        if ($nn -ne $null -and $nv -ne $null -and $nn -eq $nv) { $nuovo = $c; break }
    }
    if ($nuovo) {
        if ($Applica) { $t.Connect = ";DATABASE=" + $nuovo; $t.RefreshLink() }
        ("  RICOLLEGA  {0,-55} -> {1}" -f $t.Name, $nuovo.Substring($MSYS.Length + 1)); $ok++
    } else {
        ("  RESTA      {0,-55}    {1}  (nessuna tabella uguale dentro MSYS)" -f $t.Name, $vecchio); $no++
    }
}
$db.Close()
""; if ($Applica) { "Ricollegate: $ok  -  da decidere: $no" } else { "PROVA (niente modificato). Ricollegabili: $ok  -  da decidere: $no" }
