# GENERA_MASTER_PLAN_GENERICO.ps1
# Aggiorna la sezione generata di un master plan di microprogetto (regola 2 e 6 di MSYS_00_REGOLE_CODIFICA.md).
#
# Legge il database del microprogetto in sola lettura (DAO) ed elenca tabelle, query, form e report
# con nome breve e Description. Riscrive SOLO il blocco tra <!-- GENERATO:INIZIO --> e <!-- GENERATO:FINE -->
# del file OBJECT\MASTER_PLAN\<MICRO>_00_MASTER_PLAN.md. Il resto del file non viene toccato.
#
# USO: .\GENERA_MASTER_PLAN_GENERICO.ps1 -MicroDir "C:\...\MSys_DF14"
# Codici di uscita: 0 = aggiornato, 3 = microprogetto senza master plan o senza database (saltato), 2 = errore

param([Parameter(Mandatory = $true)][string]$MicroDir)

$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
# traccia: una riga per ogni fase, con l'ora, per capire dove si ferma
function Passo([string]$msg) { Write-Output ('    PASSO ' + (Get-Date -Format 'HH:mm:ss.fff') + '  ' + $msg) }
Passo ('ambiente: 64bit=' + [Environment]::Is64BitProcess + ', PowerShell ' + $PSVersionTable.PSVersion + ', utente ' + $env:USERNAME + ', exe ' + (Get-Command powershell -ErrorAction SilentlyContinue).Source)
$MicroDir = (Resolve-Path -LiteralPath $MicroDir).Path
$nomeCartella = Split-Path -Leaf $MicroDir
if ($nomeCartella -notmatch '^(?i)MSys_([A-Z]{2}\d{2})') { Write-Output "SALTATO ${nomeCartella}:nome cartella non riconosciuto"; exit 3 }
$codice = $Matches[1].ToUpperInvariant()

# database: MDB\ con il codice nel nome, esclusi GE_, backup e log
$dbCandidati = @(Get-ChildItem -LiteralPath (Join-Path $MicroDir 'MDB') -Filter *.mdb -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match "(?i)$codice" -and $_.Name -notmatch '^(?i)GE_' })
$mpCandidati = @(Get-ChildItem -LiteralPath (Join-Path $MicroDir 'OBJECT\MASTER_PLAN') -Filter '*_00_MASTER_PLAN.md' -File -ErrorAction SilentlyContinue)
if ($dbCandidati.Count -eq 0) { Write-Output "SALTATO ${nomeCartella}:nessun database $codice in MDB"; exit 3 }
if ($mpCandidati.Count -eq 0) { Write-Output "SALTATO ${nomeCartella}:nessun master plan *_00_MASTER_PLAN.md in OBJECT\MASTER_PLAN"; exit 3 }
$DbPath = $dbCandidati[0].FullName
$MasterPlan = $mpCandidati[0].FullName
Passo "database scelto: $DbPath"
Passo "master plan scelto: $MasterPlan"

$rows = New-Object System.Collections.Generic.List[object]
function Get-Desc { param($obj) try { return [string]$obj.Properties('Description').Value } catch { return '' } }
function Add-Row { param([string]$Tipo, [string]$Nome, [string]$Desc, [string]$Nota)
    $rows.Add([pscustomobject]@{ Tipo = $Tipo; Nome = $Nome; Descrizione = $Desc; Nota = $Nota }) }

Passo 'creo oggetto DAO.DBEngine.120'
$engine = New-Object -ComObject DAO.DBEngine.120
Passo ('motore DAO creato, versione ' + $engine.Version)
Passo 'apro il database in sola lettura'
$db = $engine.OpenDatabase($DbPath, $false, $true)
Passo ('database aperto, tabelle ' + $db.TableDefs.Count + ', query ' + $db.QueryDefs.Count)
try {
    foreach ($t in $db.TableDefs) {
        if ($t.Name.StartsWith('~')) { continue }
        if (($t.Attributes -band 0x80000000) -ne 0) { continue }
        if ($t.Name -cmatch '^MSys[A-Z]') { continue }
        $collegata = (($t.Attributes -band 0x40000000) -ne 0)
        $nota = if ($collegata) { 'tabella collegata' } else { "campi: $($t.Fields.Count)" }
        Add-Row 'Tabella' $t.Name (Get-Desc $t) $nota
    }
    foreach ($q in $db.QueryDefs) {
        if ($q.Name.StartsWith('~')) { continue }
        $sql = ([string]$q.SQL).TrimStart()
        $tipo = if ($sql -match '^(?i)SELECT') { 'Query SELECT' }
                elseif ($sql -match '^(?i)UPDATE') { 'Query UPDATE' }
                elseif ($sql -match '^(?i)DELETE') { 'Query DELETE' }
                elseif ($sql -match '^(?i)INSERT') { 'Query INSERT' }
                elseif ($sql -match '^(?i)(CREATE|ALTER|DROP)') { 'Query DDL' }
                else { 'Query altra' }
        Add-Row $tipo $q.Name (Get-Desc $q) ''
    }
    foreach ($cont in @(@{ N = 'Forms'; T = 'Form' }, @{ N = 'Reports'; T = 'Report' })) {
        foreach ($doc in $db.Containers($cont.N).Documents) {
            if ($doc.Name.StartsWith('~')) { continue }
            Add-Row $cont.T $doc.Name (Get-Desc $doc) ''
        }
    }
}
finally {
    $db.Close()
    [void][Runtime.InteropServices.Marshal]::ReleaseComObject($db)
    [void][Runtime.InteropServices.Marshal]::ReleaseComObject($engine)
}

$blocco = New-Object System.Collections.Generic.List[string]
$blocco.Add("Generato il $(Get-Date -Format 'yyyy-MM-dd HH:mm') da GENERA_MASTER_PLAN_GENERICO.ps1 (database: ``MDB\$($dbCandidati[0].Name)``).")
$blocco.Add('')
$blocco.Add('| Tipo | Nome | Descrizione | Nota |')
$blocco.Add('|---|---|---|---|')
foreach ($r in ($rows | Sort-Object Tipo, Nome)) {
    $desc = if ([string]::IsNullOrWhiteSpace($r.Descrizione)) { 'MANCANTE' } else { $r.Descrizione.Replace('|', '/') }
    $blocco.Add("| $($r.Tipo) | $($r.Nome) | $desc | $($r.Nota) |")
}
$senzaDesc = @($rows | Where-Object { [string]::IsNullOrWhiteSpace($_.Descrizione) }).Count
$troppoLunghi = @($rows | Where-Object { $_.Nome.Length -gt 64 }).Count
$blocco.Add('')
$blocco.Add("Oggetti totali: $($rows.Count). Senza descrizione: $senzaDesc. Nomi oltre 64 caratteri: $troppoLunghi.")

$md = [IO.File]::ReadAllLines($MasterPlan, $utf8)
$inizio = [array]::IndexOf($md, '<!-- GENERATO:INIZIO -->')
$fine = [array]::IndexOf($md, '<!-- GENERATO:FINE -->')
if ($inizio -lt 0 -or $fine -lt 0 -or $fine -le $inizio) {
    Write-Output "SALTATO ${nomeCartella}:marcatori GENERATO mancanti in $MasterPlan"; exit 3
}
$nuovo = New-Object System.Collections.Generic.List[string]
for ($k = 0; $k -le $inizio; $k++) { $nuovo.Add($md[$k]) }
foreach ($l in $blocco) { $nuovo.Add($l) }
for ($k = $fine; $k -lt $md.Count; $k++) { $nuovo.Add($md[$k]) }
Passo "scrivo il blocco generato in $MasterPlan (righe: $($blocco.Count))"
[IO.File]::WriteAllLines($MasterPlan, $nuovo.ToArray(), $utf8)
Passo 'scrittura completata'
Write-Output "AGGIORNATO ${nomeCartella}:$($mpCandidati[0].Name)  (oggetti: $($rows.Count), senza descrizione: $senzaDesc)"
exit 0
