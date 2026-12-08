# ==================================================================================================
#  inventario_msys.ps1  -  inventario in SOLA LETTURA di tutti i database dei microprogetti MSYS
#  Legge  : <MSYS>\<microprogetto>\MDB\*.mdb  (non entra nelle cartelle di backup)
#  Scrive : <MASTER_PLAN>\MDB\INPUTS\inventario.json  (lo usa genera_master_plan.py)
#  Non modifica nessun database: apertura DAO in sola lettura.
# ==================================================================================================
$ErrorActionPreference = "Continue"
$master = Split-Path -Parent $PSScriptRoot                 # ...\MSys_AA_PROJECT_E_MASTER_PLAN
$root   = Split-Path -Parent (Split-Path -Parent $master)   # ...\MSYS (MSys_DEF_MSYS_PROJECT sta in 00_PROGETTO_MASTER_PLAN)
$dati   = Join-Path $master "MDB\INPUTS"
New-Item -ItemType Directory -Force $dati | Out-Null
$out    = Join-Path $dati "inventario.json"

$e = New-Object -ComObject DAO.DBEngine.120
$res = @()
$cartelle = Get-ChildItem $root -Recurse -Directory -Force | Where-Object { $_.Name -match '^(?i)(MSys_|Msys_)' -and $_.Parent -and $_.Parent.Parent -and $_.Parent.Parent.FullName -eq $root -and $_.Name -notmatch '^(AA_|tmp)' -and $_.FullName -ne $master -and $_.FullName -notmatch '\\06_SALVATAGGI\\' }
foreach ($c in $cartelle) {
  foreach ($f in Get-ChildItem (Join-Path $c.FullName "MDB") -File -ErrorAction SilentlyContinue | Where-Object { $_.Extension -match '^\.(mdb|accdb)$' }) {
    $o = [ordered]@{ cartella = $c.Name; file = $f.Name; percorso = $f.FullName; kb = [int]($f.Length / 1KB)
                     modificato = $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm"); errore = ""
                     tabelle = @(); collegate = @(); query = @(); form = @(); report = @(); macro = @(); moduli = @() }
    try {
      $db = $e.OpenDatabase($f.FullName, $false, $true)
      foreach ($td in $db.TableDefs) {
        if (($td.Attributes -band 0x80000002) -ne 0 -or $td.Name -like "~*") { continue }
        if ($td.Connect) { $o.collegate += [ordered]@{ nome = $td.Name; sorgente = $td.SourceTableName; db = ($td.Connect -replace '^.*DATABASE=', '' -replace ';.*$', '') } }
        else { $o.tabelle += $td.Name }
      }
      foreach ($q in $db.QueryDefs) { if ($q.Name -notlike "~*") { $o.query += $q.Name } }
      $o.form   = @($db.Containers.Item("Forms").Documents   | ForEach-Object Name)
      $o.report = @($db.Containers.Item("Reports").Documents | ForEach-Object Name)
      $o.macro  = @($db.Containers.Item("Scripts").Documents | Where-Object { $_.Name -notlike "~*" } | ForEach-Object Name)
      $o.moduli = @($db.Containers.Item("Modules").Documents | ForEach-Object Name)
      $db.Close()
    } catch { $o.errore = $_.Exception.Message }
    $res += [pscustomobject]$o
    "{0,-30} {1}" -f $c.Name, $f.Name
  }
}
$res | ConvertTo-Json -Depth 5 | Out-File -Encoding utf8 $out
"inventario scritto: $out  ($($res.Count) database)"
