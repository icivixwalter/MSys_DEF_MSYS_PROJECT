# Struttura delle cartelle e collegamenti tra microprogetti

> File GENERATO da `STRUMENTI\struttura_msys.ps1` il 08/12/2026 18:44 (sola lettura): non modificarlo a mano.
> Le attivita' vengono dalla tabella #04 di [MSYS_00_MASTER_PLAN](MSYS_00_MASTER_PLAN.md#04-mappa-dei-microprogetti): per cambiarle si cambia li'.

## 1 Struttura navigabile delle cartelle

Ogni riga apre il **master plan del microprogetto** (o la sua scheda generata dal README) e la **cartella**.

```
MSYS\
  MSYS_ATTIVA_GEST\                L1  livello 1 - applicazione MASTER: form master AA_MSys_FORM_M01_GESTI...
  MSys_BASE_DEF_PROJECT\           L2  (non in mappa #04)
  MSys_DEF_FORM_MASTER\            L2  (non in mappa #04)
  MSys_DEF_MSYS_PROJECT\           L2  (non in mappa #04)
  MSys_DF00\                       L2  modello base da copiare per un nuovo microprogetto
  MSys_DF01\                       L2  comandi e menu
  MSys_DF02\                       L2  tipi di oggetto (FORM, QUERY, TABELLE...)
  MSys_DF03\                       L2  quote
  MSys_DF04\                       L2  utile
  MSys_DF05\                       L2  (nei vecchi README: attributi della tabella)
  MSys_DF06\                       L2  attributi della tabella
  MSys_DF10\                       L2  utile
  MSys_DF11\                       L2  codici di progetto
  MSys_DF12\                       L2  utile
  MSys_DF13\                       L2  DLL del progetto: tabelle Msys_DF13_DLL_PROGETTO, Msys_DF14_DLL_LIB...
  MSys_DF14\                       L2  utile
  MSys_TB01_PROGETTI\              L2  progetti, tipi oggetti (TB02) ed elenco oggetti (TB03)
  MSys_TB06_MENU\                  L2  menu: voci (TB06), funzioni (TB07), oggetti (TB08)
  MSys_TB12_FILES\                 L2  base comune: libreria di classi (LOG, FILE, DATABASE, OGGETTI, cont...
  Msys_TB30_UTIL\                  L2  utilita' di esportazione e importazione degli oggetti tra progetti ...
  MSys_TB40_PROG\                  L2  archivio dei progetti in lavorazione (progetti e pagine): unica fon...
  MSys_TB99_LINK\                  L2  tutti i collegamenti di tutti i microprogetti da DF01 a TB40_PROG +...
  MSys_TREEVIEW\                   L2  treeview: ultimo microprogetto
```

| Liv. | Codice | Cartella | Attivita' | Master plan | Database (KB) |
|---|---|---|---|---|---|
| 1 | L1 | [`MSYS_ATTIVA_GEST`](../../../06_SALVATAGGI/MSYS_ATTIVA_GEST/) | **livello 1 - applicazione MASTER**: form master `AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER` che carica le sottoform di tutti i microprogetti (progetti e pagine da TB40) | [apri](../../../06_SALVATAGGI/MSYS_ATTIVA_GEST/OBJECT/MASTER_PLAN/Master%20Plan%20MSys.html) | `MSYS_ATTIVA_GEST_OGGETTI.mdb` 5188 |
| 2 | - | [`MSys_BASE_DEF_PROJECT`](../../../00_PROGETTO_MASTER_PLAN/MSys_BASE_DEF_PROJECT/) | **non in mappa #04: da aggiungere o archiviare** | manca (R6) | - |
| 2 | - | [`MSys_DEF_FORM_MASTER`](../../../01_FORM_MASTER/MSys_DEF_FORM_MASTER/) | **non in mappa #04: da aggiungere o archiviare** | [apri](../../../01_FORM_MASTER/MSys_DEF_FORM_MASTER/OBJECT/MASTER_PLAN/Master%20Plan%20MSys.html) | `Msys_DEF_FORM_MASTER.mdb` 8448 |
| 2 | - | [`MSys_DEF_MSYS_PROJECT`](../../../00_PROGETTO_MASTER_PLAN/MSys_DEF_MSYS_PROJECT/) | **non in mappa #04: da aggiungere o archiviare** | [apri](MSYS_00_MASTER_PLAN.html) | - |
| 2 | DF00 | [`MSys_DF00`](../../../02_MODELLO_DF/MSys_DF00/) | **modello base** da copiare per un nuovo microprogetto | [apri](MICROPROGETTI/MSys_DF00.html) | `GE_MSys_DF00.mdb` 888<br>`MSys_DF00.mdb` 1064 |
| 2 | DF01 | [`MSys_DF01`](../../../02_MODELLO_DF/MSys_DF01/) | **comandi e menu** | [apri](MICROPROGETTI/MSys_DF01.html) | `GE_MSys_DF01_COMANDI.mdb` 3680<br>`MSys_DF01.mdb` 1232 |
| 2 | DF02 | [`MSys_DF02`](../../../02_MODELLO_DF/MSys_DF02/) | **tipi di oggetto** (FORM, QUERY, TABELLE...) | [apri](MICROPROGETTI/MSys_DF02.html) | `GE_MSys_DF02.mdb` 888<br>`MSys_DF02.mdb` 1064 |
| 2 | DF03 | [`MSys_DF03`](../../../02_MODELLO_DF/MSys_DF03/) | **quote** | [apri](MICROPROGETTI/MSys_DF03.html) | `GE_MSys_DF03.mdb` 792<br>`MSys_DF03.mdb` 1128 |
| 2 | DF04 | [`MSys_DF04`](../../../02_MODELLO_DF/MSys_DF04/) | utile | [apri](MICROPROGETTI/MSys_DF04.html) | `GE_MSys_DF04.mdb` 872<br>`MSys_DF04.mdb` 1068 |
| 2 | DF05 | [`MSys_DF05`](../../../02_MODELLO_DF/MSys_DF05/) | (nei vecchi README: attributi della tabella) | [apri](MICROPROGETTI/MSys_DF05.html) | `GE_MSys_DF05.mdb` 448<br>`MSys_DF05.mdb` 500 |
| 2 | DF06 | [`MSys_DF06`](../../../02_MODELLO_DF/MSys_DF06/) | **attributi della tabella** | [apri](MICROPROGETTI/MSys_DF06.html) | - |
| 2 | DF10 | [`MSys_DF10`](../../../02_MODELLO_DF/MSys_DF10/) | utile | [apri](MICROPROGETTI/MSys_DF10.html) | - |
| 2 | DF11 | [`MSys_DF11`](../../../02_MODELLO_DF/MSys_DF11/) | **codici di progetto** | [apri](MICROPROGETTI/MSys_DF11.html) | `GE_Msys_DF11_COD_PROGETTO.accdb` 1292<br>`GE_Msys_DF11_COD_PROGETTO.mdb` 1076<br>`GE_Msys_DF11_COD_PROGETTO.mdb` 1000<br>`MSys_DF11.mdb` 584 |
| 2 | DF12 | [`MSys_DF12`](../../../02_MODELLO_DF/MSys_DF12/) | utile | [apri](MICROPROGETTI/MSys_DF12.html) | `GE_MSys_DF12.mdb` 244<br>`MSys_DF12.mdb` 284 |
| 2 | DF13 | [`MSys_DF13`](../../../02_MODELLO_DF/MSys_DF13/) | **DLL del progetto**: tabelle `Msys_DF13_DLL_PROGETTO`, `Msys_DF14_DLL_LIBRERIE`, `Msys_DLL_LIBRERIE`; moduli `MSys_DF13_Mdl01/Mdl04` | [apri](MICROPROGETTI/MSys_DF13.html) | `GE_MSys_DF13.mdb` 1696<br>`MSys_DF13.mdb` 472 |
| 2 | DF14 | [`MSys_DF14`](../../../02_MODELLO_DF/MSys_DF14/) | utile | [apri](MICROPROGETTI/MSys_DF14.html) | `MSys_DF14.mdb` 268 |
| 2 | TB01 | [`MSys_TB01_PROGETTI`](../../../03_ARCHIVI_TB/MSys_TB01_PROGETTI/) | progetti, tipi oggetti (TB02) ed elenco oggetti (TB03) | [apri](../../../03_ARCHIVI_TB/MSys_TB01_PROGETTI/MASTER_PLAN/MSys_TB01_00_MASTER_PLAN.html) | `GE_Msys_TB01_PROGETTI.mdb` 17528<br>`Msys_TB01_PROGETTI.mdb` 3996<br>`Msys_TB02_TIPO_OGGETTI.MDB` 1204<br>`Msys_TB03_ELENCO_ObjProgetti.mdb` 2192 |
| 2 | TB06 | [`MSys_TB06_MENU`](../../../03_ARCHIVI_TB/MSys_TB06_MENU/) | menu: voci (TB06), funzioni (TB07), oggetti (TB08) | [apri](../../../03_ARCHIVI_TB/MSys_TB06_MENU/MASTER_PLAN/MSys_TB06_00_MASTER_PLAN.html) | `GE_MSys_TB06_MENU.mdb` 4776<br>`MSys_TB06_MENU_VOCI.mdb` 2944<br>`MSys_TB07_MENU_FUNZIONI.mdb` 2220<br>`MSys_TB08_MENU_OGGETTI.mdb` 1408 |
| 2 | TB12 | [`MSys_TB12_FILES`](../../../03_ARCHIVI_TB/MSys_TB12_FILES/) | **base comune**: libreria di classi (LOG, FILE, DATABASE, OGGETTI, controlli prima dell'uso `cls05`) da trasferire ai clienti (R3, R4); moduli interni (test, help, duplicati); form GESTIONI, registro servizi, help | [apri](../../../03_ARCHIVI_TB/MSys_TB12_FILES/MASTER_PLAN/MSys_TB12_00_MASTER_PLAN.html) | `Msys_TB12_FILES.mdb` 5496<br>`Msys_TB12_FILES_BACKUP_PRE_MERGE_CLS05_2026_12_07_21_09_25.mdb` 5528 |
| 2 | TB30 | [`Msys_TB30_UTIL`](../../../03_ARCHIVI_TB/Msys_TB30_UTIL/) | **utilita' di esportazione e importazione** degli oggetti tra progetti (A -> B), come soggetto principale o terzo | [apri](MICROPROGETTI/Msys_TB30_UTIL.html) | `Msys_TB30_UTIL.mdb` 11572<br>`Msys_TB30_UTIL_casa.mdb` 11572<br>`Msys_TB30_UTIL.mdb` 20260 |
| 2 | TB40 | [`MSys_TB40_PROG`](../../../03_ARCHIVI_TB/MSys_TB40_PROG/) | **archivio dei progetti in lavorazione** (progetti e pagine): **unica** fonte di progetti e pagine della form master; le vecchie 401, 402, 501, 502 sono cancellate (06/12/2026) | [apri](MICROPROGETTI/MSys_TB40_PROG.html) | `GE_MSys_TB40_PROG.mdb` 3840<br>`MSys_TB40_PROG.mdb` 460 |
| 2 | TB99 | [`MSys_TB99_LINK`](../../../03_ARCHIVI_TB/MSys_TB99_LINK/) | **tutti i collegamenti** di tutti i microprogetti da DF01 a TB40_PROG + TREEVIEW | [apri](../../../03_ARCHIVI_TB/MSys_TB99_LINK/MASTER_PLAN/MSys_TB99_00_MASTER_PLAN.html) | `MSys_TB99_LINK.mdb` 19268 |
| 2 | — | [`MSys_TREEVIEW`](../../../04_TREEVIEW/MSys_TREEVIEW/) | treeview: ultimo microprogetto | [apri](MICROPROGETTI/MSys_TREEVIEW.html) | `TREEVIEW.mdb` 16088 |

Dentro ogni microprogetto (regola R6):

| Sottocartella | Contenuto |
|---|---|
| `MDB\` | `MSys_<COD>.mdb` back-end (solo tabelle) + `GE_MSys_<COD>.mdb` front-end (oggetti); `BACKUP_CLAUDE_*` e `Logs\` esclusi da git |
| `OBJECT\` | oggetti esportati in testo: `CLASSI\`, `FORMS\`, `TABLES\`, `HTML\` (help) |
| `MASTER_PLAN\` | `<COD>_00_MASTER_PLAN.md` + `.html`, `IMMAGINI\`, `STRUMENTI\` |
| `README_*.md`, `git_*.BAT` | descrizione; salvataggio su GitHub (un repository per microprogetto) |

## 2 Collegamenti tra microprogetti

Per ogni microprogetto: da quali microprogetti prende tabelle collegate (numero di tabelle). Le frecce devono andare
**in una sola direzione** (R2). **FUORI MSYS** = collegamenti alla vecchia cartella o ad altri percorsi: in ufficio non funzionano
(dettaglio in [MSYS_04](MSYS_04_COLLEGAMENTI_FUORI_MSYS.md)).

| Microprogetto | Prende tabelle da | Fuori MSYS |
|---|---|---|
| `MSYS_ATTIVA_GEST` | `MSys_DF01` (3), `MSys_DF11` (4), `MSys_DF13` (3), `MSys_TB40_PROG` (5) | **27** |
| `MSys_DEF_FORM_MASTER` | `02_MODELLO_DF` (10), `03_ARCHIVI_TB` (5) | **13** |
| `MSys_DF00` | - | **2** |
| `MSys_DF01` | - | **13** |
| `MSys_DF02` | - | **2** |
| `MSys_DF03` | - | **13** |
| `MSys_DF05` | - | **2** |
| `MSys_DF11` | - | **24** |
| `MSys_DF12` | - | **2** |
| `MSys_DF13` | `02_MODELLO_DF` (2) | **3** |
| `MSys_TB01_PROGETTI` | `02_MODELLO_DF` (1) | **77** |
| `MSys_TB06_MENU` | `02_MODELLO_DF` (1), `03_ARCHIVI_TB` (14) | 0 |
| `Msys_TB30_UTIL` | `03_ARCHIVI_TB` (5), `Msys_TB12_FILES` (6), `MSys_TB99_LINK` (4) | **6** |
| `MSys_TB40_PROG` | `03_ARCHIVI_TB` (5) | 0 |
| `MSys_TB99_LINK` | `02_MODELLO_DF` (23), `03_ARCHIVI_TB` (43), `04_TREEVIEW` (5) | 0 |
| `MSys_TREEVIEW` | `02_MODELLO_DF` (4) | 0 |

Nessun collegamento nei due sensi.

