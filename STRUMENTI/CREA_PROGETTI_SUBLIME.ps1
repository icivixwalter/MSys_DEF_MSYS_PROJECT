# CREA_PROGETTI_SUBLIME.ps1
# Ogni microprogetto ha il suo progetto Sublime Text nella radice della propria cartella,
# per tenere i readme e i file .md locali. Il progetto non e' codice: sta fuori da OBJECT.
#
# Crea Project_<CARTELLA>.sublime-project dove manca. Non sovrascrive quelli esistenti.
# USO: .\CREA_PROGETTI_SUBLIME.ps1

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..\..')).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)

$micro = Get-ChildItem -Path $root -Recurse -Directory -Force -ErrorAction SilentlyContinue |
    Where-Object {
        $_.Name -match '^(?i)MSys_[A-Z]{2}\d{2}' -and
        $_.FullName -notmatch 'BACKUP_|06_SALVATAGGI|AA_SALVATAGGI' -and
        (Test-Path -LiteralPath (Join-Path $_.FullName 'OBJECT'))
    }

$creati = 0; $esistenti = 0
foreach ($m in $micro) {
    $nome = "Project_$($m.Name).sublime-project"
    $file = Join-Path $m.FullName $nome
    if (Test-Path -LiteralPath $file) { $esistenti++; continue }
    $contenuto = "{`n`t`"folders`": [`n`t`t{`n`t`t`t`"path`": `".`"`n`t`t}`n`t]`n}`n"
    [IO.File]::WriteAllText($file, $contenuto, $utf8)
    $creati++
    Write-Output ("CREATO {0}" -f $file.Replace($root + '\', ''))
}
Write-Output "Microprogetti: $($micro.Count)   creati: $creati   gia' presenti: $esistenti"
