# RICOSTRUISCI_LIVELLI.ps1
# Ricostruisce l'albero dei livelli di MSYS e allinea i repository da struttura_repository.txt.
#   0. la radice MSYS (riga con cartella '.') e' il primo repository: se la cartella madre e' vuota fa git clone
#      (cosi' tornano il navigatore e i file liberi); se ha gia' .git fa git pull --ff-only
#   1. per ogni altro repository della mappa: se la cartella manca fa git clone, altrimenti git pull --ff-only
#   2. crea le cartelle di livello mancanti (con LEGGIMI.md, perche' Git non conserva le cartelle vuote)
# I livelli vengono creati DOPO i repository: la cartella madre deve essere vuota quando si clona la radice.
# Non forza mai nulla e non tocca cartelle non vuote senza .git.
# Richiamato da AGGIORNA_TUTTO.ps1 prima del PULL collettivo e dalla voce Z del navigatore unico (NAVIGATORE_N01_PRINCIPALE.bat).

$ErrorActionPreference = 'Continue'
$env:GIT_TERMINAL_PROMPT = '0'

$strumenti = $PSScriptRoot
$root = (Resolve-Path -LiteralPath (Join-Path $strumenti '..\..\..')).Path
$mappa = Join-Path $strumenti 'struttura_repository.txt'
$utf8 = New-Object System.Text.UTF8Encoding($false)

# Livelli dell'albero (cartelle di primo livello sotto MSYS)
$livelli = @(
    @{ Nome = '00_PROGETTO_MASTER_PLAN'; Testo = 'Livello 00: master plan generale e strumenti (STRUMENTI). Contenuto nel repository MSys_DEF_MSYS_PROJECT.' },
    @{ Nome = '01_FORM_MASTER';          Testo = 'Livello 01: form master (Msys_DEF_FORM_MASTER).' },
    @{ Nome = '02_MODELLO_DF';           Testo = 'Livello 02: modelli DF. Ogni sottocartella MSys_DFxx e'' un repository separato.' },
    @{ Nome = '03_ARCHIVI_TB';           Testo = 'Livello 03: archivi TB. Ogni sottocartella MSys_TBxx e'' un repository separato.' },
    @{ Nome = '04_TREEVIEW';             Testo = 'Livello 04: treeview (MSys_TREEVIEW).' },
    @{ Nome = '05_HASH';                 Testo = 'Livello 05: manifest hash (repository MSYS_HASH).' },
    @{ Nome = '06_SALVATAGGI';           Testo = 'Livello 06: salvataggi 7z per microprogetto. NON va su GitHub.' }
)

# Lettura mappa
if (-not (Test-Path -LiteralPath $mappa)) { Write-Output "Mappa non trovata: $mappa"; exit 3 }
$righe = Get-Content -LiteralPath $mappa -Encoding UTF8 |
    Where-Object { $_.Trim() -ne '' -and -not $_.TrimStart().StartsWith('#') }
$coppie = @(foreach ($r in $righe) {
    $parti = $r -split '\s+->\s+'
    if ($parti.Count -eq 2) { [pscustomobject]@{ Url = $parti[0].Trim(); Rel = $parti[1].Trim() } }
})
# la radice va per prima, prima che la cartella madre si riempia di sottocartelle
$coppie = @(@($coppie | Where-Object { $_.Rel -eq '.' }) + @($coppie | Where-Object { $_.Rel -ne '.' }))
$percorsiRepo = @($coppie | ForEach-Object { $_.Rel })

# 0-1. Repository (radice compresa)
$clonati = 0; $aggiornati = 0; $errori = @(); $num = 0
foreach ($c in $coppie) {
    $num++; $pos = '[' + $num + '/' + $coppie.Count + ']'
    $dest = if ($c.Rel -eq '.') { $root } else { Join-Path $root $c.Rel }
    if (Test-Path -LiteralPath (Join-Path $dest '.git')) {
        $out = (git -C $dest pull --ff-only 2>&1) -join ' '
        if ($LASTEXITCODE -eq 0) { $aggiornati++; Write-Output "$pos AGGIORNATO $($c.Rel)" } else { $errori += "PULL $($c.Rel): $out"; Write-Output "$pos ERRORE PULL $($c.Rel): $out" }
        continue
    }
    if ((Test-Path -LiteralPath $dest) -and @(Get-ChildItem -LiteralPath $dest -Force).Count -gt 0) {
        $errori += "NON CLONATO $($c.Rel): la cartella esiste, non e' vuota e non ha .git"
        Write-Output "$pos ERRORE NON CLONATO $($c.Rel): la cartella esiste, non e' vuota e non ha .git"
        continue
    }
    $parent = Split-Path -Parent $dest
    if (-not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Path $parent | Out-Null }
    $out = (git clone --quiet $c.Url $dest 2>&1) -join ' '
    if ($LASTEXITCODE -eq 0) { $clonati++; Write-Output "$pos CLONATO $($c.Rel)" } else { $errori += "CLONE $($c.Rel): $out"; Write-Output "$pos ERRORE CLONE $($c.Rel): $out" }
}
Write-Output "Repository: clonati $clonati, aggiornati $aggiornati, errori $($errori.Count)."

# 2. Livelli (dopo i repository)
$creati = 0
foreach ($l in $livelli) {
    $dir = Join-Path $root $l.Nome
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null; $creati++ }
    # Un livello che e' anche repository (05_HASH) non riceve file: lo clona il passo 0-1.
    if ($percorsiRepo -contains $l.Nome) { continue }
    $leggimi = Join-Path $dir 'LEGGIMI.md'
    if (-not (Test-Path -LiteralPath $leggimi)) {
        [System.IO.File]::WriteAllText($leggimi, ($l.Testo + "`r`n"), $utf8)
    }
}
Write-Output "Livelli: cartelle create $creati su $($livelli.Count)."

foreach ($e in $errori) { Write-Output "  ERRORE $e" }
if ($errori.Count -gt 0) { exit 1 } else { exit 0 }
