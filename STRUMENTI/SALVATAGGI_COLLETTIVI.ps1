# SALVATAGGI_COLLETTIVI.ps1
# Recovery di tutti i progetti MSYS in 06_SALVATAGGI, una sottocartella per progetto.
#
# Per ogni progetto (cartelle di livello 2 sotto 00..04) crea un archivio 7z con data progressiva:
#   06_SALVATAGGI\DF01_SALVATAGGI\DF01_2026_12_08.7z
#   se esiste gia' il giorno: DF01_2026_12_08_2.7z, _3, ...
#
# Metadati git (sezione 10 di CLAUDE.md): .git e .gitignore copiati, con git status nel file git_status.txt:
#   cartella madre:  06_SALVATAGGI\GIT_METADATI\<repository>_<data>\   (radice, 00, 02, 03, 04, 05, 08 - sempre)
#   microprogetti:   <microprogetto>\AA_SALVATAGGI\GIT_METADATI\<microprogetto>_<data>\   (solo se ha un .git)
#
# Sono recovery delle microstrutture: 06_SALVATAGGI non appartiene a nessun repository,
# quindi NON va su GitHub. Non cancella mai un archivio esistente.
#
# USO: .\SALVATAGGI_COLLETTIVI.ps1 [-Solo DF14]   (senza -Solo: tutti i progetti)
# Codici di uscita: 0 = tutto salvato, 1 = alcuni errori, 2 = non eseguito (Access aperto o 7-Zip assente)

param([string]$Solo = '')

$ErrorActionPreference = 'Continue'
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..\..')).Path
$salv = Join-Path $root '06_SALVATAGGI'
$sette = 'C:\Program Files\7-Zip\7z.exe'
$livelli = @('00_PROGETTO_MASTER_PLAN', '01_FORM_MASTER', '02_MODELLO_DF', '03_ARCHIVI_TB', '04_TREEVIEW')

# log di questa esecuzione nel livello 20 (trascrizione completa), aperto a fine lavoro con il giudizio
$logRun = Join-Path $root ('20_LOG\LOG_SALVATAGGI_' + (Get-Date -Format 'yyyy-MM-dd_HHmmss') + '.txt')
New-Item -ItemType Directory -Force -Path (Split-Path $logRun) | Out-Null
Start-Transcript -Path $logRun -Force | Out-Null
function Passo([string]$msg) { Write-Output ('PASSO ' + (Get-Date -Format 'HH:mm:ss.fff') + '  ' + $msg) }
function Finisci([int]$codice, [string]$giudizio) {
    Write-Output ''
    Write-Output $giudizio
    Write-Output ('Log di questa esecuzione: ' + $logRun)
    # la pagina GitHub del master plan si aggiorna a ogni salvataggio, anche con errori
    try { & (Join-Path $PSScriptRoot 'genera_github_msys.ps1') } catch { Write-Output ('Pagina GitHub non aggiornata: ' + $_.Exception.Message) }
    # la pagina GitHub e' l'ultimo file generato: committata anche lei, se il repository 00 esiste gia' come funzione
    if (Get-Command Commit-Automatico -ErrorAction SilentlyContinue) { Commit-Automatico (Join-Path $root '00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT') 'MSys_DEF_MSYS_PROJECT' }
    Stop-Transcript | Out-Null
    Start-Process notepad.exe -ArgumentList ('"' + $logRun + '"')
    exit $codice
}
Passo ('SALVATAGGI MSYS - ' + (Get-Date -Format 'dd/MM/yyyy HH:mm:ss') + '  cartella ' + $root + '  parametro -Solo: ' + $(if ($Solo) { $Solo } else { 'tutti' }))

if (-not (Test-Path -LiteralPath $sette)) { Passo ('7-Zip non trovato in ' + $sette); Finisci 2 'ESITO NON ESEGUITO: 7-Zip non installato nel percorso previsto.' }
Passo '7-Zip trovato'
if (@(Get-Process MSACCESS -ErrorAction SilentlyContinue).Count -gt 0) {
    Passo 'Access aperto: salvataggio non eseguito'
    Finisci 2 'ESITO NON ESEGUITO: Access e'' aperto. Chiudilo prima del salvataggio, cosi i database sono coerenti.'
}
Passo 'Access chiuso: procedo'

$progetti = foreach ($l in $livelli) {
    $cartella = Join-Path $root $l
    if (Test-Path -LiteralPath $cartella) {
        Get-ChildItem -LiteralPath $cartella -Directory -Force | Where-Object { $_.Name -notmatch 'BACKUP_' }
    }
}
if ($Solo -ne '') { $progetti = @($progetti | Where-Object { $_.Name -match "(?i)$Solo" }) }
Passo ('progetti da salvare: ' + @($progetti).Count + ' - ' + (($progetti | ForEach-Object { $_.Name }) -join ', '))

$data = Get-Date -Format 'yyyy_MM_dd'
$log = Join-Path $root '20_LOG\SALVATAGGI_LOG.txt'   # registro dei salvataggi: livello 20, non in 06_SALVATAGGI
New-Item -ItemType Directory -Force -Path $salv | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path $log) | Out-Null
function Write-Log([string]$t) { Add-Content -LiteralPath $log -Value ("{0}  {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $t) -Encoding UTF8 }

# copia .git e .gitignore/.gitattributes in una cartella nuova (con progressivo, mai sovrascritta) + git status
function Salva-Metadati([string]$percorso, [string]$destBase, [string]$etichetta) {
    New-Item -ItemType Directory -Force -Path $destBase | Out-Null
    $dest = Join-Path $destBase ("{0}_{1}" -f $etichetta, $data)
    $n = 2
    while (Test-Path -LiteralPath $dest) { $dest = Join-Path $destBase ("{0}_{1}_{2}" -f $etichetta, $data, $n); $n++ }
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -LiteralPath (Join-Path $percorso '.git') -Destination (Join-Path $dest '.git') -Recurse -Force
    foreach ($f in @('.gitignore', '.gitattributes')) {
        $src = Join-Path $percorso $f
        if (Test-Path -LiteralPath $src) { Copy-Item -LiteralPath $src -Destination (Join-Path $dest $f) -Force }
    }
    $stato = @()
    try { $stato = @(& git -C $percorso status --short) } catch { $stato = @('git non eseguibile: ' + $_.Exception.Message) }
    if ($stato.Count -eq 0) { $stato = @('pulito') }
    Set-Content -LiteralPath (Join-Path $dest 'git_status.txt') -Value $stato -Encoding UTF8
    $esito = if ($stato[0] -eq 'pulito') { 'pulito' } else { 'con ' + $stato.Count + ' righe in git status (non committate)' }
    Write-Output ("OK  GIT  {0}: {1}" -f $etichetta, $esito)
    Write-Log ("OK GIT {0} {1} -> {2}" -f $etichetta, $esito, $dest.Replace($root + '\', ''))
}

$errori = 0
foreach ($p in $progetti) {
    if ($p.Name -match '^(?i)MSys_([A-Z]{2}\d{2})') { $sigla = $Matches[1].ToUpperInvariant() }
    else { $sigla = ($p.Name -replace '^(?i)MSys_', '') -replace '[^A-Za-z0-9_]', '_' }
    $cartellaSalv = Join-Path $salv ($sigla + '_SALVATAGGI')
    New-Item -ItemType Directory -Force -Path $cartellaSalv | Out-Null

    $base = "$sigla`_$data"
    $archivio = Join-Path $cartellaSalv "$base.7z"
    $n = 2
    while (Test-Path -LiteralPath $archivio) { $archivio = Join-Path $cartellaSalv ("{0}_{1}.7z" -f $base, $n); $n++ }

    # le cartelle di salvataggio dei microprogetti (AA_SALVATAGGI, AA_BACKUP_GITHUB, BACKUP_*) restano fuori a ogni livello
    $argomenti = @('a', '-t7z', '-mx=5', '-xr!*.ldb', '-xr!*.laccdb', '-xr!~$*', '-xr!AA_SALVATAGGI', '-xr!AA_BACKUP_GITHUB', '-xr!BACKUP_*', $archivio, (Join-Path $p.FullName '*'))
    Passo ('7-Zip: ' + $p.Name + ' -> ' + $archivio.Replace($root + '\', ''))
    & $sette @argomenti | Out-Null
    $codice = $LASTEXITCODE
    Passo ('7-Zip terminato, codice ' + $codice + ' per ' + $p.Name)
    if (($codice -eq 0 -or $codice -eq 1) -and (Test-Path -LiteralPath $archivio)) {
        $mb = [math]::Round((Get-Item -LiteralPath $archivio).Length / 1MB, 1)
        $stato = if ($codice -eq 1) { 'OK (avviso 7-Zip)' } else { 'OK' }
        Write-Output ("{0}  {1} MB  {2}" -f $stato, $mb, $archivio.Replace($root + '\', ''))
        Write-Log ("{0} {1} {2} MB {3}" -f $stato, $p.FullName.Replace($root + '\', ''), $mb, $archivio.Replace($root + '\', ''))
    } else {
        $errori++
        Write-Output ("ERRORE 7-Zip (codice {0}): {1}" -f $codice, $p.Name)
        Write-Log ("ERRORE codice {0} {1}" -f $codice, $p.FullName.Replace($root + '\', ''))
    }
}
# pagine generate e indice regole: rigenerate prima dei commit, cosi' i commit contengono la versione aggiornata
$strum = Join-Path $root '00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\STRUMENTI'
foreach ($gen in @('genera_master_plan.py', 'menu_msys.py')) {
    try { & python (Join-Path $strum $gen) | Out-Null; Passo ('generato: ' + $gen + ' (exit ' + $LASTEXITCODE + ')') }
    catch { $errori++; Write-Output ('ERRORE ' + $gen + ': ' + $_.Exception.Message); Write-Log ('ERRORE ' + $gen) }
}
try { & (Join-Path $strum 'GENERA_INDICE_REGOLE.ps1') | Out-Null; Passo 'generato: indice regole' }
catch { $errori++; Write-Output ('ERRORE indice regole: ' + $_.Exception.Message); Write-Log 'ERRORE indice regole' }

# commit automatici: un commit per repository con modifiche, messaggio standard. Mai push, mai --force.
function Commit-Automatico([string]$percorso, [string]$etichetta) {
    if (-not (Test-Path -LiteralPath (Join-Path $percorso '.git'))) { return }
    $sporco = @(& git -C $percorso status --short)
    if ($sporco.Count -eq 0) { return }
    & git -C $percorso add -A | Out-Null
    $msg = "Aggiornamento automatico $data (salvataggi S)`n`nCo-Authored-By: Claude Haiku 5.5 <noreply@anthropic.com>"
    $msg | & git -C $percorso commit -q -F -
    if ($LASTEXITCODE -eq 0) {
        Write-Output ("OK  COMMIT  {0}: {1} file" -f $etichetta, $sporco.Count)
        Write-Log ("OK COMMIT {0} {1} file" -f $etichetta, $sporco.Count)
    } else {
        $script:errori++
        Write-Output ("ERRORE commit " + $etichetta)
        Write-Log ("ERRORE commit " + $etichetta)
    }
}
$repoCommit = @('.', '00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT', '02_MODELLO_DF', '03_ARCHIVI_TB', '04_TREEVIEW', '05_HASH', '08_BAT')
foreach ($r in $repoCommit) {
    $etich = if ($r -eq '.') { 'RADICE_MSYS' } else { Split-Path $r -Leaf }
    Commit-Automatico (Join-Path $root $r) $etich
}
foreach ($p in $progetti) {
    if ($p.Name -eq 'MSys_DEF_MSYS_PROJECT') { continue }   # gia' committato come repository 00 sopra
    Commit-Automatico $p.FullName $p.Name
}

# metadati git della cartella madre: sempre, anche con -Solo
$repoMadre = @('.', '00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT', '02_MODELLO_DF', '03_ARCHIVI_TB', '04_TREEVIEW', '05_HASH', '08_BAT')
foreach ($r in $repoMadre) {
    $percorso = Join-Path $root $r
    $etich = if ($r -eq '.') { 'RADICE_MSYS' } else { Split-Path $r -Leaf }
    if (-not (Test-Path -LiteralPath (Join-Path $percorso '.git'))) { Write-Output ("SALTATO  nessun .git: " + $etich); continue }
    try { Salva-Metadati $percorso (Join-Path $salv 'GIT_METADATI') $etich }
    catch { $errori++; Write-Output ("ERRORE metadati " + $etich + ": " + $_.Exception.Message); Write-Log ("ERRORE metadati " + $etich) }
}
# metadati git dei microprogetti che sono un repository: in AA_SALVATAGGI, mai su GitHub
$senzaGit = 0
foreach ($p in $progetti) {
    if ($p.Name -eq 'MSys_DEF_MSYS_PROJECT') { continue }   # repository 00: gia' nella cartella madre
    if (-not (Test-Path -LiteralPath (Join-Path $p.FullName '.git'))) { $senzaGit++; continue }
    try { Salva-Metadati $p.FullName (Join-Path $p.FullName 'AA_SALVATAGGI\GIT_METADATI') $p.Name }
    catch { $errori++; Write-Output ("ERRORE metadati " + $p.Name + ": " + $_.Exception.Message); Write-Log ("ERRORE metadati " + $p.Name) }
}
if ($senzaGit -gt 0) { Write-Output ("Microprogetti senza .git (metadati non salvati): " + $senzaGit) }

# manifest hash CASA (sezione 7, punto 4): dopo i commit, poi commit di 05_HASH e copia in 06_SALVATAGGI\HASH_SALVATAGGI
$hashScript = Join-Path $root '05_HASH\GENERA_MANIFEST_HASH.ps1'
if (Test-Path -LiteralPath $hashScript) {
    try {
        & powershell -NoProfile -ExecutionPolicy Bypass -File $hashScript -Luogo CASA | Out-Null
        if ($LASTEXITCODE -ne 0) { throw ('exit ' + $LASTEXITCODE) }
        Passo 'manifest hash CASA rigenerato'
        Commit-Automatico (Join-Path $root '05_HASH') '05_HASH'
        $cartellaHash = Join-Path $salv 'HASH_SALVATAGGI'
        New-Item -ItemType Directory -Force -Path $cartellaHash | Out-Null
        foreach ($f in @('HASH_GIACOMO_CASA.txt', 'HASH_GIACOMO_CASA.html')) {
            $src = Join-Path $root ('05_HASH\' + $f)
            if (-not (Test-Path -LiteralPath $src)) { continue }
            $stem = [IO.Path]::GetFileNameWithoutExtension($f); $ext = [IO.Path]::GetExtension($f)
            $dst = Join-Path $cartellaHash ("{0}_{1}{2}" -f $stem, $data, $ext); $n = 2
            while (Test-Path -LiteralPath $dst) { $dst = Join-Path $cartellaHash ("{0}_{1}_{2}{3}" -f $stem, $data, $n, $ext); $n++ }
            Copy-Item -LiteralPath $src -Destination $dst
            Write-Output ('OK  HASH  ' + $dst.Replace($root + '\', ''))
            Write-Log ('OK HASH ' + $dst.Replace($root + '\', ''))
        }
    } catch {
        $errori++
        Write-Output ('ERRORE manifest hash CASA: ' + $_.Exception.Message)
        Write-Log ('ERRORE manifest hash CASA: ' + $_.Exception.Message)
    }
}

# CLAUDE.md (regole di programmazione, radice MSYS): copia nei salvataggi con progressivo, mai sovrascritta
$claudeMd = Join-Path $root 'CLAUDE.md'
if (Test-Path -LiteralPath $claudeMd) {
    $cartellaClaude = Join-Path $salv 'RADICE_SALVATAGGI'
    New-Item -ItemType Directory -Force -Path $cartellaClaude | Out-Null
    $destClaude = Join-Path $cartellaClaude ("CLAUDE_$data.md")
    $n = 2
    while (Test-Path -LiteralPath $destClaude) { $destClaude = Join-Path $cartellaClaude ("CLAUDE_{0}_{1}.md" -f $data, $n); $n++ }
    try {
        Copy-Item -LiteralPath $claudeMd -Destination $destClaude
        Write-Output ("OK  CLAUDE.md  " + $destClaude.Replace($root + '', ''))
        Write-Log ("OK CLAUDE.md " + $destClaude.Replace($root + '', ''))
    } catch {
        $errori++
        Write-Output ("ERRORE copia CLAUDE.md: " + $_.Exception.Message)
        Write-Log ("ERRORE copia CLAUDE.md: " + $_.Exception.Message)
    }
} else {
    Write-Output 'CLAUDE.md non trovato nella radice MSYS: non copiato.'
}
Write-Output "Progetti: $($progetti.Count)   errori: $errori   log: $log"
if ($errori -gt 0) { Finisci 1 ('ESITO CON ERRORI: ' + $errori + ' progetti non salvati, vedere le righe ERRORE.') }
else { Finisci 0 ('ESITO BUONO: ' + $progetti.Count + ' progetti salvati, nessun errore.') }
