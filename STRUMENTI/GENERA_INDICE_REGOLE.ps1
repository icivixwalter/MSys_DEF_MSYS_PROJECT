# GENERA_INDICE_REGOLE.ps1
# Scrive in fondo a CLAUDE.md (radice MSYS) il sommario gerarchico e l'indice alfabetico delle regole.
# Viene riscritto tutto cio' che sta dal titolo "## 11. Indice delle regole (generato)" in poi.
# Il resto di CLAUDE.md non si tocca.
# Uso:  powershell -ExecutionPolicy Bypass -File GENERA_INDICE_REGOLE.ps1 [-Clau percorso]
# Poi:  python genera_master_plan.py   (rigenera la pagina REGOLE DI PROGRAMMAZIONE)

param([string]$Clau = '')
$ErrorActionPreference = 'Stop'

if (-not $Clau) { $Clau = Join-Path $PSScriptRoot '..\..\..\CLAUDE.md' }
$path = (Resolve-Path -LiteralPath $Clau).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw = [IO.File]::ReadAllText($path, $utf8)
$nl = if ($raw.Contains("`r`n")) { "`r`n" } else { "`n" }
$MARK = '## 11. Indice delle regole (generato)'

# 1) corpo di CLAUDE.md senza la vecchia coda generata
$righe = New-Object System.Collections.Generic.List[string]
$righe.AddRange([string[]]($raw -split "\r?\n"))
$fine = $righe.IndexOf($MARK)
if ($fine -ge 0) { $righe.RemoveRange($fine, $righe.Count - $fine) }
while ($righe.Count -gt 0 -and $righe[$righe.Count - 1].Trim() -eq '') { $righe.RemoveAt($righe.Count - 1) }

# stessa regola delle ancore HTML di genera_master_plan.py: minuscole, tutto il resto diventa '-'
function Ancora([string]$t) { ([regex]::Replace($t.ToLowerInvariant(), '[^a-z0-9]+', '-')).Trim('-') }

# lettera iniziale senza accenti; cifre e simboli vanno in '0-9'
function Lettera([string]$t) {
    $s = $t.Normalize([Text.NormalizationForm]::FormD)
    $sb = New-Object System.Text.StringBuilder
    foreach ($c in $s.ToCharArray()) {
        if (([Globalization.CharUnicodeInfo]::GetUnicodeCategory($c)).ToString() -ne 'NonSpacingMark') { [void]$sb.Append($c) }
    }
    $p = $sb.ToString().Trim().ToUpperInvariant()
    if ($p.Length -gt 0 -and $p[0] -ge 'A' -and $p[0] -le 'Z') { return [string]$p[0] }
    return '0-9'
}

# 2) titoli (## e ###) e parole chiave della tabella della sezione 0
$heads = @()
$kw = @()
$dentroCodice = $false
$nelZero = $false
for ($i = 0; $i -lt $righe.Count; $i++) {
    $r = $righe[$i]
    if ($r -match '^\s*```') { $dentroCodice = -not $dentroCodice; continue }
    if ($dentroCodice) { continue }
    if ($r -match '^(##|###) (.+)$') {
        $lv = $Matches[1].Length
        $txt = $Matches[2].Trim()
        $nelZero = ($txt -like '0. *')
        $heads += [pscustomobject]@{ Liv = $lv; Testo = $txt; Anc = (Ancora $txt) }
    }
    elseif ($nelZero -and $r -match '^\|' -and $r -notmatch '^\|\s*Argomento' -and $r -notmatch '^\|\s*-') {
        $cel = $r.Trim().Trim('|') -split '\|'
        if ($cel.Count -ge 3 -and $cel[2] -match '\(#([^)]+)\)') {
            $anc = $Matches[1]
            $arg = $cel[0].Trim()
            foreach ($k in ($cel[1] -split ',')) {
                $k = $k.Trim()
                if ($k) { $kw += [pscustomobject]@{ Testo = $k; Anc = $anc; Nota = "parola chiave, sezione: $arg" } }
            }
        }
    }
}

$dup = $heads | Group-Object Anc | Where-Object { $_.Count -gt 1 }
foreach ($d in $dup) { Write-Warning "ancora duplicata: $($d.Name)" }

# 3) sommario gerarchico
$out = New-Object System.Collections.Generic.List[string]
$out.Add('')
$out.Add($MARK)
$out.Add('')
$out.Add('Generato da `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\STRUMENTI\GENERA_INDICE_REGOLE.ps1`: non modificare a mano. Dopo ogni modifica di questo file si rigenera con lo script, poi con `genera_master_plan.py`.')
$out.Add('')
$out.Add('**Sommario gerarchico**')
$out.Add('')
foreach ($h in $heads) {
    $disp = $h.Testo -replace '`', ''
    if ($h.Liv -eq 2) { $out.Add("- **[$disp](#$($h.Anc))**") }
    else { $out.Add("    - [$disp](#$($h.Anc))") }
}

# 4) indice alfabetico: titoli (senza numero) e parole chiave, raggruppati per lettera
$voci = @()
foreach ($h in $heads) {
    $t = ($h.Testo -replace '`', '') -replace '^\d+(\.\d+)*\.?\s+', ''
    $nota = if ($h.Liv -eq 2) { 'sezione' } else { 'paragrafo' }
    $voci += [pscustomobject]@{ Testo = $t; Anc = $h.Anc; Nota = $nota }
}
$voci += $kw
$voci = @($voci | Sort-Object Testo, Anc -Unique)
$ordine = @($voci | ForEach-Object { Lettera $_.Testo } | Sort-Object -Unique)

$out.Add('')
$out.Add('**Indice alfabetico**')
foreach ($L in $ordine) {
    $out.Add('')
    $out.Add("**$L**")
    foreach ($v in ($voci | Where-Object { (Lettera $_.Testo) -eq $L })) {
        $out.Add("- [$($v.Testo)](#$($v.Anc)) - $($v.Nota)")
    }
}

# 5) riscrittura: solo se il contenuto cambia
$tutte = New-Object System.Collections.Generic.List[string]
$tutte.AddRange($righe)
$tutte.AddRange($out)
$testo = [string]::Join($nl, $tutte) + $nl
if ($testo -ne $raw) {
    [IO.File]::WriteAllText($path, $testo, $utf8)
    Write-Output "Scritto: $path"
} else {
    Write-Output "Nessuna modifica: $path"
}
Write-Output ("Sommario: {0} titoli. Alfabetico: {1} voci. Lettere: {2}" -f $heads.Count, $voci.Count, ($ordine -join ' '))
