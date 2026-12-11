# COPIA_DA_GITHUB.ps1 - copia integrale di MSYS ricostruita da GitHub (comando 04 del navigatore).
#  1) crea una cartella NUOVA accanto a MSYS (MSYS_COPIA_<data-ora>) e ci clona la radice MSYS_RADICE
#  2) clona dentro la copia il master plan (MSys_DEF_MSYS_PROJECT), che contiene RICOSTRUISCI_LIVELLI.ps1
#  3) lancia RICOSTRUISCI_LIVELLI.ps1 della COPIA: clona o aggiorna tutti i repository della mappa
# Non tocca la MSYS in uso. Non sovrascrive e non cancella nulla: se la destinazione esiste, non fa niente.
# Porta da GitHub solo cio' che GitHub contiene: non i database .mdb, non 06_SALVATAGGI, non 20_LOG,
# non i commit locali non ancora pubblicati e non le modifiche non committate.
# Log: 20_LOG\COPIA_DA_GITHUB_LOG.txt della MSYS in uso (in aggiunta).
# Uso: .\COPIA_DA_GITHUB.ps1 [-Destinazione <cartella nuova>]
# Codici di uscita: 0 = copia completa, 1 = copia con errori (la cartella resta, da controllare), 2 = non eseguito

param([string]$Destinazione = '')

$ErrorActionPreference = 'Continue'
$env:GIT_TERMINAL_PROMPT = '0'

$strum  = $PSScriptRoot
$msys   = (Resolve-Path -LiteralPath (Join-Path $strum '..\..\..')).Path
$radice = Split-Path -Parent $msys
$log    = Join-Path $msys '20_LOG\COPIA_DA_GITHUB_LOG.txt'
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $log) | Out-Null

function Scrivi([string]$t) {
    $riga = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '  ' + $t
    Write-Output $riga
    Add-Content -LiteralPath $log -Value $riga -Encoding UTF8
}

$urlRadice = 'https://github.com/icivixwalter/MSYS_RADICE.git'
$urlDef    = 'https://github.com/icivixwalter/MSys_DEF_MSYS_PROJECT.git'

if ($Destinazione -eq '') { $Destinazione = Join-Path $radice ('MSYS_COPIA_' + (Get-Date -Format 'yyyy_MM_dd_HHmmss')) }

if (Test-Path -LiteralPath $Destinazione) {
    Scrivi ('ESITO NON ESEGUITO: la destinazione esiste gia'' (' + $Destinazione + '). Nulla e'' stato toccato.')
    exit 2
}

Scrivi ('COPIA DA GITHUB: inizio, destinazione ' + $Destinazione)
New-Item -ItemType Directory -Path $Destinazione | Out-Null

# 1) radice
$out = (git clone --quiet $urlRadice $Destinazione 2>&1) -join ' '
if ($LASTEXITCODE -ne 0) {
    Scrivi ('ERRORE clone della radice MSYS_RADICE: ' + $out)
    Scrivi ('ESITO: NON COMPLETATA. La cartella ' + $Destinazione + ' resta cosi'' com''e'', da controllare o cancellare a mano.')
    exit 1
}
Scrivi 'radice MSYS_RADICE clonata'

# 2) master plan, che contiene lo script di ricostruzione
$defDest = Join-Path $Destinazione '00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT'
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $defDest) | Out-Null
$out = (git clone --quiet $urlDef $defDest 2>&1) -join ' '
if ($LASTEXITCODE -ne 0) {
    Scrivi ('ERRORE clone del master plan MSys_DEF_MSYS_PROJECT: ' + $out)
    Scrivi ('ESITO: NON COMPLETATA. La cartella ' + $Destinazione + ' resta cosi'' com''e'', da controllare o cancellare a mano.')
    exit 1
}
Scrivi 'master plan MSys_DEF_MSYS_PROJECT clonato'

# 3) ricostruzione di tutti i livelli e repository dentro la COPIA
Scrivi 'ricostruzione dei livelli e dei repository dalla mappa (dentro la copia)'
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $defDest 'STRUMENTI\RICOSTRUISCI_LIVELLI.ps1') 2>&1 |
    ForEach-Object { Scrivi ('  ' + $_) }
$esito = $LASTEXITCODE

# controllo finale: i repository devono esserci
$repo = @(Get-ChildItem -LiteralPath $Destinazione -Recurse -Directory -Force -Filter '.git' -ErrorAction SilentlyContinue).Count
Scrivi ('repository con .git nella copia: ' + $repo)

if ($esito -eq 0) {
    Scrivi ('ESITO: COPIA COMPLETATA DA GITHUB in ' + $Destinazione)
    Scrivi 'Nota: la copia contiene solo quello che e'' su GitHub (vedi commento in testa allo script).'
    exit 0
} else {
    Scrivi ('ESITO: COPIA CON ERRORI in ' + $Destinazione + ' (vedi le righe sopra). Nulla di MSYS e'' stato toccato.')
    exit 1
}
