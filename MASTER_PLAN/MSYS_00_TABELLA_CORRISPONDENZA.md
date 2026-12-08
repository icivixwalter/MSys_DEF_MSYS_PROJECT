# MSYS - Tabella di corrispondenza (vecchio percorso → nuovo percorso)

Stato: **decisioni chiuse, nessuna modifica applicata**. Lo spostamento segue l'ordine della sezione 7.

Legenda azioni: **SPOSTA** (cambia percorso), **RINOMINA** (cambia nome), **INVARIATO**, **DECIDERE** (serve una scelta), **ELIMINA** (dopo verifica).

## 1. Livelli

| Livello | Cartella |
|---|---|
| `00_PROGETTO_MASTER_PLAN` | progetto e master plan |
| `01_FORM_MASTER` | form master generale |
| `02_MODELLO_DF` | modelli DFxx da ricopiare con i bat |
| `03_ARCHIVI_TB` | archivi di gestione |
| `04_TREEVIEW` | treeview |
| `05_HASH` | confronto hash e manifest |
| `06_SALVATAGGI` | backup e archivi |

## 2. Cartelle di primo livello

| Vecchio percorso | Nuovo percorso | Azione | Note |
|---|---|---|---|
| `MSys_DEF_MSYS_PROJECT\` | `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\` | SPOSTA | contiene master plan, regole, tabella corrispondenza |
| `MSys_BASE_DEF_PROJECT\` | `00_PROGETTO_MASTER_PLAN\MSys_BASE_DEF_PROJECT\` | SPOSTA | **vuota**: regole da caricare |
| `MSYS_DEF_FORM_MASTER\` | `01_FORM_MASTER\MSys_DEF_FORM_MASTER\` | SPOSTA | form master da cui partire |
| `MSYS_ATTIVA_GEST\` | — | ELIMINA | progetto sostituito da `MSYS_DEF_FORM_MASTER`; **prima** verificare modifiche non su GitHub e `git_*.BAT` |
| `MSys_DF00` … `MSys_DF14` | `02_MODELLO_DF\MSys_DFxx\` | SPOSTA | vedi sezione 3 |
| `MSys_TB01_PROGETTI\` | `03_ARCHIVI_TB\MSys_TB01_PROGETTI\` | SPOSTA | |
| `MSys_TB06_MENU\` | `03_ARCHIVI_TB\MSys_TB06_MENU\` | SPOSTA | |
| `MSys_TB40_PROG\` | `03_ARCHIVI_TB\MSys_TB40_PROG\` | SPOSTA | |
| `MSys_TB99_LINK\` | `03_ARCHIVI_TB\MSys_TB99_LINK\` | SPOSTA | catalogo tabelle: aggiornare **tutti** i percorsi interni |
| `Msys_TB12_FILES\` | `03_ARCHIVI_TB\MSys_TB12_FILES\` | RINOMINA + SPOSTA | `Msys_` → `MSys_` per uniformità |
| `Msys_TB30_UTIL\` | `03_ARCHIVI_TB\Msys_TB30_UTIL\` | SPOSTA | `TB30` è un archivio: resta tra gli archivi con il codice attuale. Il nome verrà reso significativo in una fase successiva |
| `MSys_TREEVIEW\` | `04_TREEVIEW\MSys_TREEVIEW\` | SPOSTA | funzionante, da completare |
| `MSYS_HASH\` | `05_HASH\` | RINOMINA + SPOSTA | ricostruire con lo script di manifest |
| `AA_SALVATAGGI\` | `06_SALVATAGGI\` | RINOMINA + SPOSTA | backup zip |
| `MDB\` (radice) | — | DECIDERE | cartella residua, nessun database |
| `TEST_SYNC\` | — | DECIDERE | cartella di prova, 4 voci |
| `tmpmz5mpx5a\`, `a.txt` | — | ELIMINA | residui, dopo verifica |

## 3. Microprogetti DFxx (`02_MODELLO_DF`)

Per ogni `MSys_DFxx` il percorso cambia in `02_MODELLO_DF\MSys_DFxx\` e i file `.mdb` restano con lo stesso nome (sono già referenziati dal catalogo).

| Microprogetto | Database presenti | Azione | Note |
|---|---|---|---|
| MSys_DF00 | `MSys_DF00.mdb`, `GE_MSys_DF00.mdb` | SPOSTA | modello con i bat |
| MSys_DF01 | `MSys_DF01.mdb`, `GE_MSys_DF01_COMANDI.mdb` | SPOSTA | |
| MSys_DF02 | `MSys_DF02.mdb`, `GE_MSys_DF02.mdb` | SPOSTA | |
| MSys_DF03 | `MSys_DF03.mdb`, `GE_MSys_DF03.mdb` | SPOSTA | |
| MSys_DF04 | `MSys_DF04.mdb`, `GE_MSys_DF04.mdb` | SPOSTA | |
| MSys_DF05 | `MSys_DF05.mdb`, `GE_MSys_DF05.mdb` | SPOSTA | |
| MSys_DF06 | nessuno | DECIDERE | senza database: modello incompleto? |
| MSys_DF10 | nessuno | DECIDERE | senza database: modello incompleto? |
| MSys_DF11 | `MSys_DF11.mdb`, `GE_Msys_DF11_COD_PROGETTO.mdb` (2 copie: `MDB\` e `EXE\`) | SPOSTA + DECIDERE | verificare il duplicato in `EXE\` |
| MSys_DF12 | `MSys_DF12.mdb`, `GE_MSys_DF12.mdb` | SPOSTA | |
| MSys_DF13 | `MSys_DF13.mdb`, `GE_MSys_DF13.mdb` | SPOSTA | catalogo `Msys_DF14_DLL_LIBRERIE` punta qui: da correggere |
| MSys_DF14 | `MSys_DF14.mdb` | SPOSTA | regole di codifica già applicate |

## 4. Database `.mdb` in archivi e utilità

| Vecchio percorso | Nuovo percorso | Azione | Note |
|---|---|---|---|
| `MSYS_DEF_FORM_MASTER\MDB\MSYS_ATTIVA_GEST_OGGETTI.mdb` | `01_FORM_MASTER\MSys_DEF_FORM_MASTER\MDB\Msys_DEF_FORM_MASTER.mdb` | RINOMINA | nome confermato (codice riservato `DEF`); stesso file dell'ex `MSYS_ATTIVA_GEST` |
| `MSYS_ATTIVA_GEST\MDB\MSYS_ATTIVA_GEST_OGGETTI.mdb` | — | ELIMINA | duplicato della form master, dopo verifica |
| `MSys_TB01_PROGETTI\MDB\*` (4 file) | invariati, sotto `03_ARCHIVI_TB` | SPOSTA | |
| `MSys_TB06_MENU\MDB\*` (4 file) | invariati, sotto `03_ARCHIVI_TB` | SPOSTA | |
| `MSys_TB40_PROG\MDB\*` (2 file) | invariati, sotto `03_ARCHIVI_TB` | SPOSTA | |
| `MSys_TB99_LINK\MDB\MSys_TB99_LINK.mdb` | invariato, sotto `03_ARCHIVI_TB` | SPOSTA | catalogo: aggiornare percorsi |
| `Msys_TB12_FILES\MDB\Msys_TB12_FILES.mdb` | `MSys_TB12_FILES\MDB\MSys_TB12_FILES.mdb` | RINOMINA cartella | |
| `Msys_TB12_FILES\MDB\OLD_2026_12\*.mdb` | `06_SALVATAGGI\...` | SPOSTA | archivio |
| `Msys_TB30_UTIL\MDB\Msys_TB30_UTIL.mdb` | invariato | SPOSTA | progetto attuale |
| `Msys_TB30_UTIL\MDB\Msys_TB30_UTIL_2026_12_08\*` | `06_SALVATAGGI\...` | SPOSTA | backup datato |
| `Msys_TB30_UTIL\MDB\OLD\*` (5 file) | `06_SALVATAGGI\...` | SPOSTA | archivio, anche `MSYS_UTILITA.mdb` |
| `MSys_TREEVIEW\MDB\TREEVIEW.mdb` | invariato | SPOSTA | codice `UT03` (decisione 5) |

## 5. Script di radice

| File | Azione | Note |
|---|---|---|
| `DOS_ATTIVA_*.bat`, `DOS_FOR_*.bat`, `AGGIORNA_PROFILI_WT.*`, `AVVIA_CLAUDE_MSYS_ACCESS.bat`, `CONFRONTA_HASH.ps1` | RIVEDERE percorsi | aggiornare i percorsi interni |
| `git_*.BAT`, `git_*.txt` | RIVEDERE | non toccare finché non si creano i repository |

## 6. Decisioni (tutte chiuse)

Nessuna cartella o file viene eliminato: ciò che non serve va in `06_SALVATAGGI`.

| # | Questione | Decisione | Motivo |
|---|---|---|---|
| 1 | Nome del database della form master | `Msys_DEF_FORM_MASTER.mdb` | codice riservato `DEF`, top-down |
| 2 | `Msys_TB30_UTIL` | resta in `03_ARCHIVI_TB`, codice `TB30` | è un archivio; il nome significativo verrà dopo |
| 3 | `MSys_DF06` e `MSys_DF10` | restano in `02_MODELLO_DF`, marcati **in definizione, non ricopiare** | contengono solo sottocartelle vuote; non si eliminano |
| 4 | Doppia copia `GE_Msys_DF11_COD_PROGETTO.mdb` | **non è un duplicato**: i due file hanno dimensione e data diverse. Tengo `MDB\` come copia di lavoro. La copia `EXE\` va in `06_SALVATAGGI\MSys_DF11_EXE\`, dopo aver verificato che nessun bat o collegamento la usi | evita di perdere una versione |
| 5 | Codice di `TREEVIEW.mdb` | `UT03` (utilità di interfaccia) | è un'applicazione riusabile, non un archivio né una definizione |
| 6 | `MDB\` radice e `TEST_SYNC\` | `MDB\` contiene solo `LOGS\`: va in `06_SALVATAGGI\MDB_RADICE_LOGS\`. `TEST_SYNC\` è un repository git di prova: va in `06_SALVATAGGI\TEST_SYNC\`, con il suo `.git` | archiviare, non eliminare |
| 7 | Prefissi `MSys_` / `Msys_` | **cartelle** dei microprogetti: `MSys_<CODICE>`. **Oggetti e file** `.mdb`: `Msys_` come da regole di codifica. I nomi `.mdb` esistenti restano invariati, salvo quelli espressamente indicati in questa tabella | un solo criterio per tipo di elemento |

Nota sulla cartella `MSYS_HASH\`: è un repository git. Si rinomina in `05_HASH\` mantenendo il `.git`, non si ricrea.

## 7. Ordine di esecuzione dello spostamento

Da eseguire solo dopo conferma esplicita. Ogni passo ha un controllo prima di passare al successivo.

1. **Backup** di `.bat`, `.ps1`, `Msys_TB99_LINK.mdb` e del file dei link delle tabelle.
2. **Verifica riferimenti**: cercare nei `.bat` e nei collegamenti i percorsi che cambiano (in particolare `MSys_DF11\EXE\`).
3. **Creazione dei livelli** `00`…`06` vuoti, senza spostare nulla.
4. **Spostamento per livelli**, in quest'ordine: `00` (regole e master plan), `06` (archivi residui), `01` (form master), `02` (DFxx), `03` (TBxx), `04` (TREEVIEW), `05` (hash).
5. **Aggiornamento dei riferimenti**: bat, collegamenti delle tabelle, catalogo `Msys_TB99_LINK`.
6. **Verifica**: aprire la form master e un microprogetto, controllare che i collegamenti funzionino, poi rigenerare l'albero.
7. **Solo dopo**: creazione dei repository GitHub sui nomi definitivi.
