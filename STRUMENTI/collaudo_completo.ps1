# ==================================================================================================
#  collaudo_completo.ps1 - procedura completa del COLLAUDO (lo lancia COLLAUDO_MSYS.bat)
#  1) collaudo dei database (collaudo_msys.ps1, su copie)
#  2) struttura delle cartelle (struttura_msys.ps1, sola lettura)
#  3) pagine html del master plan (genera_master_plan.py, richiami_msys.py, menu_msys.py)
#  Tutto il video finisce in 20_LOG\LOG_COLLAUDO_<data-ora>.txt, che si apre a fine procedura.
# ==================================================================================================
$ErrorActionPreference = 'Continue'
$strum = $PSScriptRoot
$def   = Split-Path -Parent $strum                       # MSys_DEF_MSYS_PROJECT
$msys  = Split-Path -Parent (Split-Path -Parent $def)    # MSYS
$logDir = Join-Path $msys '20_LOG'   # i log del navigatore e dei suoi strumenti stanno nel livello 20 (CLAUDE.md, sezione 4)
New-Item -ItemType Directory -Force $logDir | Out-Null
$logF = Join-Path $logDir ('LOG_COLLAUDO_' + (Get-Date -Format 'yyyy-MM-dd_HHmmss') + '.txt')
Start-Transcript -Path $logF -Force | Out-Null
function Passo([string]$msg) { Write-Host ('PASSO ' + (Get-Date -Format 'HH:mm:ss.fff') + '  ' + $msg) }

Passo ('COLLAUDO MSYS completo - ' + (Get-Date -Format 'dd/MM/yyyy HH:mm:ss'))
Passo ('cartella MSYS: ' + $msys + ' - log: ' + $logF)

$esitoFinale = 'ESITO DA VERIFICARE'
Passo '=== 1) collaudo dei database (su copie)'
try { & (Join-Path $strum 'collaudo_msys.ps1'); Passo 'collaudo dei database terminato' }
catch { Passo ('ERRORE nel collaudo: ' + $_.Exception.Message) }

Passo '=== 2) struttura delle cartelle e collegamenti (sola lettura)'
try { & (Join-Path $strum 'struttura_msys.ps1'); Passo 'struttura terminata' }
catch { Passo ('ERRORE nella struttura: ' + $_.Exception.Message) }

Passo '=== 3) pagine html del master plan'
$py = Get-Command py -ErrorAction SilentlyContinue
foreach ($s in 'genera_master_plan.py', 'richiami_msys.py', 'menu_msys.py') {
    try {
        if ($py) { & py -3 (Join-Path $strum $s) } else { & python (Join-Path $strum $s) }
        if ($LASTEXITCODE -eq 0) { Passo ($s + ' ok') } else { Passo ($s + ' ERRORE, codice ' + $LASTEXITCODE) }
    } catch { Passo ($s + ' ERRORE: ' + $_.Exception.Message) }
}

Write-Host ''
Write-Host 'FINE PROCEDURA COMPLETA: il giudizio del collaudo e'' nella riga ESITO sopra; il dettaglio dei problemi e'' in MASTER_PLAN\MSYS_03_COLLAUDO.md'
Write-Host ('Log: ' + $logF)
Stop-Transcript | Out-Null
Start-Process notepad.exe -ArgumentList ('"' + $logF + '"')
