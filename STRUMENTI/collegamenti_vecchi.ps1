# ==================================================================================================
#  collegamenti_vecchi.ps1 - elenco delle tabelle collegate che puntano FUORI dalla cartella MSYS
#  (es. la vecchia PROGETTI_MDB\MSYS_OGGETTI). SOLA LETTURA: non modifica nessun database.
#  Per ogni collegamento cerca dentro MSYS un database con lo stesso nome di file che contiene la
#  stessa tabella, e confronta il numero di righe (vecchio / nuovo) per capire dove sono i dati.
#  Risultato: MASTER_PLAN\MSYS_04_COLLEGAMENTI_FUORI_MSYS.md
# ==================================================================================================
$ErrorActionPreference = "Stop"
$BASE = Split-Path -Parent $PSScriptRoot
$MSYS = Split-Path -Parent $BASE
$OUT  = Join-Path $BASE "MASTER_PLAN\MSYS_04_COLLEGAMENTI_FUORI_MSYS.md"
$dao  = New-Object -ComObject DAO.DBEngine.120

$tutti = Get-ChildItem $MSYS -Recurse -Include *.mdb, *.accdb -File |
    Where-Object { $_.FullName -notmatch '\\(BACKUP[^\\]*|OLD[^\\]*|AA_[^\\]*)\\' -and $_.Name -notmatch '_OLD|UFFICIO|BACKUP|^~' }
$perNome = @{}; foreach ($f in $tutti) { $k = $f.Name.ToLower(); if (-not $perNome[$k]) { $perNome[$k] = @() }; $perNome[$k] += $f.FullName }

function Righe($percorso, $tabella) {
    try { $d = $dao.OpenDatabase($percorso, $false, $true)
          $td = $null; try { $td = $d.TableDefs.Item($tabella) } catch {}
          if (-not $td) { $n = "assente" }
          elseif ($td.Connect) { $n = "assente" }            # solo collegata: i dati non sono in questo file
          else { try { $n = $d.OpenRecordset("SELECT Count(*) FROM [" + $tabella + "]").Fields.Item(0).Value } catch { $n = "assente" } }
          $d.Close(); return $n } catch { return "non apribile" }
}

$righeMd = @()
foreach ($f in $tutti) {
    $db = $dao.OpenDatabase($f.FullName, $false, $true)
    foreach ($t in $db.TableDefs) {
        if ($t.Connect -notmatch 'DATABASE=([^;]+)') { continue }
        $vecchio = $Matches[1]
        if ($vecchio.StartsWith($MSYS + "\", [StringComparison]::OrdinalIgnoreCase)) { continue }
        $src = $t.SourceTableName
        $nv = if (Test-Path -LiteralPath $vecchio) { Righe $vecchio $src } else { "file mancante" }
        $cand = $perNome[[IO.Path]::GetFileName($vecchio).ToLower()]
        $nuovo = ""; $nn = ""
        if ($cand) {
            foreach ($c in $cand) { $x = Righe $c $src; if ($x -ne "assente" -and $x -ne "non apribile") { $nuovo = $c; $nn = $x; break } }
            if (-not $nuovo) { $nuovo = $cand[0]; $nn = "tabella assente" }
        }
        $esito = if (-not $nuovo) { "NESSUN FILE in MSYS" } elseif ($nn -eq "tabella assente") { "tabella SOLO nel vecchio" }
                 elseif ("$nv" -eq "$nn") { "stesse righe: si puo' ricollegare" } else { "righe DIVERSE: decidere quale tenere" }
        $righeMd += [pscustomobject]@{ db = $f.FullName.Substring($MSYS.Length + 1); tab = $t.Name; src = $src
            vecchio = $vecchio; nv = $nv; nuovo = $(if ($nuovo) { $nuovo.Substring($MSYS.Length + 1) } else { "" }); nn = $nn; esito = $esito }
    }
    $db.Close()
}

$sb = New-Object Text.StringBuilder
[void]$sb.AppendLine("# Collegamenti che puntano fuori da MSYS")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("> File GENERATO da ``STRUMENTI\collegamenti_vecchi.ps1`` il $(Get-Date -Format 'dd/MM/yyyy HH:mm') (sola lettura). Il master plan e' in [MSYS_00_MASTER_PLAN](MSYS_00_MASTER_PLAN.md).")
[void]$sb.AppendLine("> Regola: in ufficio esiste solo la cartella MSYS scaricata da GitHub, quindi ogni collegamento deve puntare dentro MSYS.")
[void]$sb.AppendLine("")
$gruppi = $righeMd | Group-Object esito | Sort-Object Name
[void]$sb.AppendLine("**Collegamenti fuori da MSYS: $($righeMd.Count).** " + (($gruppi | % { "$($_.Name): $($_.Count)" }) -join " - "))
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| Database | Tabella collegata | Righe vecchio | Database in MSYS | Righe in MSYS | Esito |")
[void]$sb.AppendLine("|---|---|---|---|---|---|")
foreach ($r in ($righeMd | Sort-Object esito, db, tab)) {
    $tn = $r.tab.Replace('|', '\|'); if ($r.src -ne $r.tab) { $tn += " (sorgente " + $r.src.Replace('|', '\|') + ")" }
    [void]$sb.AppendLine("| ``$($r.db)`` | ``$tn`` | $($r.nv) | ``$($r.nuovo)`` | $($r.nn) | $($r.esito) |")
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("Percorsi vecchi usati:")
[void]$sb.AppendLine("")
$righeMd | Select-Object -ExpandProperty vecchio -Unique | Sort-Object | % { [void]$sb.AppendLine("- ``$($_.Replace('\','\\').Replace('\\','\'))``") }
[IO.File]::WriteAllText($OUT, $sb.ToString(), (New-Object Text.UTF8Encoding $false))
"Collegamenti fuori da MSYS: $($righeMd.Count)"; $gruppi | % { "  $($_.Name): $($_.Count)" }; "Risultato: $OUT"
