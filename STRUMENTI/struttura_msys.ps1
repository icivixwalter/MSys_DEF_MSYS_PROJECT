# ==================================================================================================
#  struttura_msys.ps1 - genera MASTER_PLAN\MSYS_05_STRUTTURA_E_COLLEGAMENTI.md (SOLA LETTURA)
#  #01# attivita' di ogni cartella: lette dalla tabella "## 04 Mappa dei microprogetti" di MSYS_00_MASTER_PLAN.md
#  #02# struttura navigabile: per ogni cartella di MSYS link al master plan del microprogetto, alla cartella,
#       sottocartelle principali e database (KB)
#  #03# collegamenti tra microprogetti: chi prende tabelle da chi (DAO in sola lettura), e quelli fuori da MSYS
#  Lo lancia GENERA_MASTER_PLAN.bat / COLLAUDO_MSYS.bat; poi genera_master_plan.py fa l'html.
# ==================================================================================================
$ErrorActionPreference = "Stop"
$BASE = Split-Path -Parent $PSScriptRoot
$MSYS = Split-Path -Parent (Split-Path -Parent $BASE)   # radice MSYS: MSys_DEF_MSYS_PROJECT sta in 00_PROGETTO_MASTER_PLAN
$MP   = Join-Path $BASE "MASTER_PLAN"
$profMP = ($MP.Substring($MSYS.Length + 1) -split '\\').Count   # profondita' di MASTER_PLAN sotto la radice
$OUT  = Join-Path $MP "MSYS_05_STRUTTURA_E_COLLEGAMENTI.md"

# --- #01# attivita' dalla mappa #04 ----------------------------------------------------------------
$attivita = @{}; $codice = @{}; $stato = @{}; $dentro = $false
foreach ($r in (Get-Content (Join-Path $MP "MSYS_00_MASTER_PLAN.md") -Encoding UTF8)) {
    if ($r -match '^## 04 ') { $dentro = $true; continue }
    if ($dentro -and $r -match '^## ') { break }
    if ($dentro -and $r -match '^\|\s*([^|]+?)\s*\|\s*`([^`]+)`\s*\|\s*(.+?)\s*\|\s*(.+?)\s*\|\s*$') {
        $attivita[$Matches[2].ToLower()] = $Matches[3]; $codice[$Matches[2].ToLower()] = $Matches[1]; $stato[$Matches[2].ToLower()] = $Matches[4]
    }
}

function Dir-Di($c) { $x = $script:cartelle | Where-Object { $_.Name -eq $c } | Select-Object -First 1; if ($x) { $x.FullName } else { Join-Path $MSYS $c } }

function UrlRel($percorso) {
    # da MSYS\MSys_AA_PROJECT_E_MASTER_PLAN\MASTER_PLAN\ a un percorso dentro MSYS
    if ($percorso.StartsWith($MP + "\", [StringComparison]::OrdinalIgnoreCase)) { $r = $percorso.Substring($MP.Length + 1) }
    else { $r = ("../" * $profMP) + $percorso.Substring($MSYS.Length + 1) }
    (($r -replace '\\', '/').Split('/') | ForEach-Object { [Uri]::EscapeDataString($_) }) -join '/'
}

function MasterPlanDi($cart) {
    $d = Dir-Di $cart
    if ($d -eq $BASE) { return "MSYS_00_MASTER_PLAN.html" }
    foreach ($s in "MASTER_PLAN", "OBJECT\MASTER_PLAN") {
        $p = Join-Path $d $s
        if (Test-Path $p) {
            $h = Get-ChildItem $p -Filter *.html | Sort-Object Name
            $scelta = @($h | Where-Object { $_.Name -match '00_MASTER_PLAN\.html$' }) + @($h | Where-Object { $_.Name -notmatch '_\d{4}_\d{2}_\d{2}' })
            if ($scelta.Count) { return (UrlRel $scelta[0].FullName) }
        }
    }
    $sk = Join-Path $MP ("MICROPROGETTI\" + $cart + ".html")
    if (Test-Path $sk) { return ("MICROPROGETTI/" + $cart + ".html") }
    return ""
}

function Livello($cart) {
    if ($cart -match '^MSys_AA_') { return 0 } elseif ($cart -match 'ATTIVA_GEST') { return 1 } else { return 2 }
}

$cartelle = Get-ChildItem $MSYS -Recurse -Directory -Force | Where-Object { $_.Name -match '^(?i)(MSys_|Msys_)' -and $_.Parent -and $_.Parent.Parent -and $_.Parent.Parent.FullName -eq $MSYS } |
    Sort-Object @{e = { Livello $_.Name } }, @{e = { $_.Name.ToUpper() } }

function Dbs($cart) {
    Get-ChildItem (Dir-Di $cart) -Recurse -Include *.mdb, *.accdb -File -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch '\\(BACKUP[^\\]*|OLD[^\\]*|AA_[^\\]*)\\' -and $_.Name -notmatch '_OLD|UFFICIO|^~' }
}

$sb = New-Object Text.StringBuilder
function W($t) { [void]$sb.AppendLine($t) }
W "# Struttura delle cartelle e collegamenti tra microprogetti"
W ""
W "> File GENERATO da ``STRUMENTI\struttura_msys.ps1`` il $(Get-Date -Format 'dd/MM/yyyy HH:mm') (sola lettura): non modificarlo a mano."
W "> Le attivita' vengono dalla tabella #04 di [MSYS_00_MASTER_PLAN](MSYS_00_MASTER_PLAN.md#04-mappa-dei-microprogetti): per cambiarle si cambia li'."
W ""
W "## 1 Struttura navigabile delle cartelle"
W ""
W "Ogni riga apre il **master plan del microprogetto** (o la sua scheda generata dal README) e la **cartella**."
W ""
W "``````"
W "MSYS\"
foreach ($c in $cartelle) {
    $l = Livello $c.Name
    $att = ($attivita[$c.Name.ToLower()] -replace '\*\*|`', '') ; if (-not $att) { $att = "(non in mappa #04)" }
    if ($att.Length -gt 70) { $att = $att.Substring(0, 67) + "..." }
    W ("  {0,-32} L{1}  {2}" -f ($c.Name + "\"), $l, $att)
}
W "``````"
W ""
W "| Liv. | Codice | Cartella | Attivita' | Master plan | Database (KB) |"
W "|---|---|---|---|---|---|"
foreach ($c in $cartelle) {
    $k = $c.Name.ToLower(); $l = Livello $c.Name
    $att = $attivita[$k]; if (-not $att) { $att = "**non in mappa #04: da aggiungere o archiviare**" }
    $cod = $codice[$k]; if (-not $cod) { $cod = "-" }
    $mpLink = MasterPlanDi $c.Name
    $mpl = if ($mpLink) { "[apri]($mpLink)" } else { "manca (R6)" }
    $fold = UrlRel ($c.FullName + "\")
    $db = @(Dbs $c.Name | ForEach-Object { "``" + $_.Name + "`` " + [int]($_.Length / 1KB) }) -join "<br>"
    if (-not $db) { $db = "-" }
    W ("| {0} | {1} | [``{2}``]({3}) | {4} | {5} | {6} |" -f $l, $cod, $c.Name, $fold, ($att -replace '\|', '\|'), $mpl, $db)
}
W ""
W "Dentro ogni microprogetto (regola R6):"
W ""
W "| Sottocartella | Contenuto |"
W "|---|---|"
W "| ``MDB\`` | ``MSys_<COD>.mdb`` back-end (solo tabelle) + ``GE_MSys_<COD>.mdb`` front-end (oggetti); ``BACKUP_CLAUDE_*`` e ``Logs\`` esclusi da git |"
W "| ``OBJECT\`` | oggetti esportati in testo: ``CLASSI\``, ``FORMS\``, ``TABLES\``, ``HTML\`` (help) |"
W "| ``MASTER_PLAN\`` | ``<COD>_00_MASTER_PLAN.md`` + ``.html``, ``IMMAGINI\``, ``STRUMENTI\`` |"
W "| ``README_*.md``, ``git_*.BAT`` | descrizione; salvataggio su GitHub (un repository per microprogetto) |"
W ""

# --- #03# collegamenti tra microprogetti ----------------------------------------------------------
W "## 2 Collegamenti tra microprogetti"
W ""
W "Per ogni microprogetto: da quali microprogetti prende tabelle collegate (numero di tabelle). Le frecce devono andare"
W "**in una sola direzione** (R2). **FUORI MSYS** = collegamenti alla vecchia cartella o ad altri percorsi: in ufficio non funzionano"
W "(dettaglio in [MSYS_04](MSYS_04_COLLEGAMENTI_FUORI_MSYS.md))."
W ""
W "| Microprogetto | Prende tabelle da | Fuori MSYS |"
W "|---|---|---|"
$dao = $null
foreach ($nomeDao in 'DAO.DBEngine.120', 'DAO.DBEngine.36', 'DAO.DBEngine.35') {
    try { $dao = New-Object -ComObject $nomeDao; break } catch { }
}
if (-not $dao) { throw 'nessun motore DAO registrato su questo PC (provati DBEngine.120, .36, .35)' }
$archi = @{}
foreach ($c in $cartelle) {
    $da = @{}; $fuori = 0
    foreach ($f in (Dbs $c.Name)) {
        try { $db = $dao.OpenDatabase($f.FullName, $false, $true) } catch { continue }
        foreach ($t in $db.TableDefs) {
            if ($t.Connect -notmatch 'DATABASE=([^;]+)') { continue }
            $p = $Matches[1]
            if (-not $p.StartsWith($MSYS + "\", [StringComparison]::OrdinalIgnoreCase)) { $fuori++; continue }
            $dest = $p.Substring($MSYS.Length + 1).Split('\')[0]
            if ($dest -ieq $c.Name) { continue }                       # collegamento interno al microprogetto
            if (-not $da[$dest]) { $da[$dest] = 0 }; $da[$dest]++
        }
        $db.Close()
    }
    $archi[$c.Name] = $da
    if ($da.Count -or $fuori) {
        $txt = ($da.GetEnumerator() | Sort-Object Name | ForEach-Object { "``" + $_.Name + "`` (" + $_.Value + ")" }) -join ", "
        if (-not $txt) { $txt = "-" }
        $fu = if ($fuori) { "**$fuori**" } else { "0" }
        W ("| ``{0}`` | {1} | {2} |" -f $c.Name, $txt, $fu)
    }
}
W ""
# giri circolari (R2)
$giri = @()
foreach ($a in $archi.Keys) { foreach ($b in $archi[$a].Keys) { if ($archi[$b] -and $archi[$b][$a] -and $a -lt $b) { $giri += "``$a`` <-> ``$b``" } } }
if ($giri.Count) { W ("**Collegamenti nei due sensi (da rivedere per R2):** " + ($giri -join ", ")) } else { W "Nessun collegamento nei due sensi." }
W ""
[IO.File]::WriteAllText($OUT, $sb.ToString(), (New-Object Text.UTF8Encoding $false))
"Risultato: $OUT"
