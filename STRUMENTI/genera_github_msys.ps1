# ==================================================================================================
#  genera_github_msys.ps1 - pagina GitHub del master plan: MASTER_PLAN\MSYS_09_GITHUB.md
#  Dati LOCALI di ogni repository MSYS (rami, modifiche, avanti/indietro dall'ultimo fetch).
#  Nessuna scrittura su GitHub. L'elenco dei repository su GitHub e' una sola lettura dell'API pubblica.
#  Lo lancia AGGIORNA_TUTTO.ps1 -Azione STATO (dopo il fetch) e si puo' lanciare a mano.
# ==================================================================================================
$ErrorActionPreference = 'Continue'
$strum = $PSScriptRoot
$def   = Split-Path -Parent $strum                       # MSys_DEF_MSYS_PROJECT
$msys  = Split-Path -Parent (Split-Path -Parent $def)    # MSYS
$out   = Join-Path $def 'MASTER_PLAN\MSYS_09_GITHUB.md'
$utente = 'icivixwalter'
$adesso = Get-Date -Format 'dd/MM/yyyy HH:mm'

$righe = New-Object System.Collections.Generic.List[string]
$righe.Add('# Repository MSYS su GitHub')
$righe.Add('')
$righe.Add('> File GENERATO da `STRUMENTI\genera_github_msys.ps1` il ' + $adesso + ': non modificarlo a mano. Dati locali dall''ultimo fetch (lanciando `G` poi `T` nel navigatore si aggiornano).')
$righe.Add('')

# --- repository locali della lista struttura -----------------------------------------------------
$voci = @(Get-Content -LiteralPath (Join-Path $strum 'struttura_repository.txt') | Where-Object { $_ -match '->' -and $_ -notmatch '^\s*#' })
$tabella = New-Object System.Collections.Generic.List[object]
$nomiLocali = @()
foreach ($v in $voci) {
    $url = ($v -split '->')[0].Trim()
    $cartella = ($v -split '->')[1].Trim()
    $p = Join-Path $msys $cartella
    if (-not (Test-Path -LiteralPath (Join-Path $p '.git'))) { continue }
    $nome = ($url -replace '\.git$', '') -replace '^.*/', ''
    $nomiLocali += $nome
    $ramo = (git -C $p rev-parse --abbrev-ref HEAD 2>$null)
    # cmd tiene fuori l'errore di git (repository senza origin/HEAD): PowerShell non lo trasforma in errore
    $predef = (cmd /c "git -C `"$p`" symbolic-ref --short refs/remotes/origin/HEAD 2>nul") -replace '^origin/', ''
    if (-not $predef) { $predef = 'n.d.' }   # non noto in locale: origin/HEAD non impostato
    $mod = @(git -C $p status --porcelain 2>$null | Where-Object { $_ -notlike '??*' }).Count
    $nonTr = @(git -C $p status --porcelain 2>$null | Where-Object { $_ -like '??*' }).Count
    $avanti = 0; $indietro = 0
    if (git -C $p rev-parse --verify --quiet '@{u}') {
        $c = (git -C $p rev-list --left-right --count '@{u}...HEAD' 2>$null) -split '\s+'
        $indietro = [int]$c[0]; $avanti = [int]$c[1]
    }
    $ultimo = (git -C $p log -1 --format='%cd' --date=format:'%d/%m/%Y' 2>$null)
    if ($avanti -gt 0)      { $stato = 'DA INVIARE (' + $avanti + ' commit)' }
    elseif ($indietro -gt 0){ $stato = 'DA SCARICARE (' + $indietro + ' commit)' }
    elseif ($predef -ne 'n.d.' -and $predef -ne 'main') { $stato = 'RAMO PREDEFINITO: ' + $predef + ' (serve main)' }
    elseif ($mod -gt 0 -or $nonTr -gt 0) { $stato = 'modifiche non committate' }
    else { $stato = 'allineato' }
    $tabella.Add([pscustomobject]@{ Nome = $nome; Cartella = $cartella; Ramo = $ramo; Predef = $predef; Stato = $stato; Mod = $mod; NonTr = $nonTr; Ultimo = $ultimo })
}

$righe.Add('## 1. Repository locali (in MSYS)')
$righe.Add('')
$righe.Add('| Repository GitHub | Cartella | Ramo locale | Ramo predefinito su GitHub | Stato | Modificati | Non tracciati | Ultimo commit |')
$righe.Add('|---|---|---|---|---|---|---|---|')
foreach ($t in ($tabella | Sort-Object Nome)) {
    $righe.Add('| `' + $t.Nome + '` | `' + $t.Cartella + '` | ' + $t.Ramo + ' | ' + $t.Predef + ' | **' + $t.Stato + '** | ' + $t.Mod + ' | ' + $t.NonTr + ' | ' + $t.Ultimo + ' |')
}
$righe.Add('')
$daFare = @($tabella | Where-Object { $_.Stato -notlike 'allineato' }).Count
$righe.Add('Repository locali: ' + $tabella.Count + '. Da sistemare: ' + $daFare + '.')
$righe.Add('')

# --- repository su GitHub non presenti in locale ----------------------------------------------------
$righe.Add('## 2. Repository MSYS su GitHub non presenti in locale')
$righe.Add('')
try {
    $api = Invoke-RestMethod -Uri ('https://api.github.com/users/' + $utente + '/repos?per_page=100&sort=name') -Headers @{ 'User-Agent' = 'msys-pagina-github' } -TimeoutSec 30
    $remoti = @($api | Where-Object { $_.name -match '^(?i)MSYS' })
    $soloRemoti = @($remoti | Where-Object { $nomiLocali -notcontains $_.name })
    $righe.Add('Elenco letto da GitHub il ' + $adesso + ' (sola lettura). Repository MSYS pubblici: ' + $remoti.Count + ', di cui non presenti in locale: ' + $soloRemoti.Count + '.')
    $righe.Add('')
    if ($soloRemoti.Count -gt 0) {
        $righe.Add('| Repository | Ramo predefinito | Ultimo push | Nota |')
        $righe.Add('|---|---|---|---|')
        foreach ($s in ($soloRemoti | Sort-Object name)) {
            $righe.Add('| `' + $s.name + '` | ' + $s.default_branch + ' | ' + ([datetime]$s.pushed_at).ToString('dd/MM/yyyy') + ' | non clonato in MSYS: da decidere |')
        }
    }
    $righe.Add('')
    $righe.Add('Repository MSYS in locale e su GitHub: ' + ($remoti.Count - $soloRemoti.Count) + '.')
} catch {
    $righe.Add('**Elenco GitHub non letto** (rete o API non disponibili): ' + $_.Exception.Message)
}
$righe.Add('')
$righe.Add('## 3. Come si legge')
$righe.Add('')
$righe.Add('- **allineato**: stesso commit di GitHub, nessuna modifica da committare.')
$righe.Add('- **DA INVIARE**: commit locali non ancora su GitHub. Si invia con `G` poi `U`.')
$righe.Add('- **DA SCARICARE**: commit su GitHub non ancora in locale. Si scaricano con `G` poi `P`.')
$righe.Add('- **RAMO PREDEFINITO**: il ramo predefinito su GitHub non e'' `main`. Va cambiato dalle impostazioni del repository.')
$righe.Add('- **modifiche non committate**: file cambiati o nuovi, da committare o lasciare fuori (vedi MSYS_06).')

[IO.File]::WriteAllText($out, ($righe -join "`r`n") + "`r`n", (New-Object Text.UTF8Encoding $false))
Write-Output ('Pagina GitHub scritta: ' + $out + '  (repository locali: ' + $tabella.Count + ', da sistemare: ' + $daFare + ')')
