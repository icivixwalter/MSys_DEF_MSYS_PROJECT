# MSYS - Albero del progetto (guida di navigazione)

Questa pagina descrive la struttura a quattro livelli e permette di arrivare da qui a ogni microprogetto e ai suoi oggetti.

> **Stato**: struttura **in vigore** dal 08/12/2026. Le cartelle sono già nella posizione della colonna "Destinazione". La colonna "Oggi" resta come storico.

---

## Livello 1 - Base (`MSys_BASE_DEF_PROJECT`)

Punto di ingresso unico. Contiene il progetto Sublime Text, le regole e il master plan generale.

```
MSys_BASE_DEF_PROJECT\
├── PROGETTO_SUBLIME\      progetto Sublime Text: idee, attività, variazioni (.md)
├── MASTER_PLAN\           regole di codifica, albero, tabella di corrispondenza, master plan generale
└── HTML\                  vista generata dai .md, sola lettura (mai da modificare)
```

| Documento | Dove si trova oggi | Destinazione |
|---|---|---|
| [REGOLE DI PROGRAMMAZIONE](MSYS_00_CLAUDE_REGOLE.html) | `MSys_DEF_MSYS_PROJECT\MASTER_PLAN\` | `MSys_BASE_DEF_PROJECT\MASTER_PLAN\` |
| [Tabella di corrispondenza](MSYS_00_TABELLA_CORRISPONDENZA.md) | `MSys_DEF_MSYS_PROJECT\MASTER_PLAN\` | `MSys_BASE_DEF_PROJECT\MASTER_PLAN\` |
| [Questa guida](MSYS_00_ALBERO_PROGETTO.md) | `MSys_DEF_MSYS_PROJECT\MASTER_PLAN\` | `MSys_BASE_DEF_PROJECT\MASTER_PLAN\` |

---

## Livello 2 - Progetti

Ogni cartella è un progetto operativo o un gruppo di microprogetti.

| Cartella (destinazione) | Contenuto | Oggi |
|---|---|---|
| `01_FORM_MASTER\MSys_DEF_FORM_MASTER` | form master generale, da copiare per i nuovi progetti | `MSYS_DEF_FORM_MASTER` |
| `02_MODELLO_DF\MSys_DFxx` | microprogetti di definizione, modelli da ricopiare con i bat | `MSys_DF00` … `MSys_DF14` |
| `03_ARCHIVI_TB\MSys_TBxx` | archivi di dati | `MSys_TB01_PROGETTI`, `MSys_TB06_MENU`, `MSys_TB40_PROG`, `MSys_TB99_LINK`, `Msys_TB12_FILES`, `Msys_TB30_UTIL` |
| `04_TREEVIEW\MSys_TREEVIEW` | treeview, in sviluppo | `MSys_TREEVIEW` |
| `05_HASH` | manifest di confronto tra ufficio e casa | `MSYS_HASH` |
| `06_SALVATAGGI` | backup e archivi | `AA_SALVATAGGI` |

---

## Livello 3 - Microprogetto

Ogni microprogetto ha la stessa struttura interna:

```
MSys_DFxx\
├── MDB\            database (.mdb), NON versionati
├── OBJECT\         codice in testo: .cls .bas .frm .md .bat .ps1
│   └── MASTER_PLAN\  master plan del microprogetto (.md) e sezione generata
├── LOGS\           log, NON versionati
└── BACKUP_*\       backup, NON versionati
```

### Microprogetti con master plan

| Microprogetto | Master plan |
|---|---|
| `MSys_DF14` - librerie DLL precaricate | [MSys_DF14_00_MASTER_PLAN.md](../../../02_MODELLO_DF/MSys_DF14/OBJECT/MASTER_PLAN/MSys_DF14_00_MASTER_PLAN.md) |

Gli altri microprogetti avranno il proprio master plan quando verranno documentati.

---

## Livello 4 - Oggetti

Dentro ogni microprogetto, gli oggetti Access seguono lo schema della regola di codifica:

`<PROGETTO>_<MICRO>_T<NN><TIPO>_<RUOLO><NN>_<NOME>`

Esempi nel microprogetto `MSys_DF14`:

| Oggetto | Tipo | Ruolo |
|---|---|---|
| `Msys_DF14_Tbl01_DLL` | tabella | - |
| `Msys_DF14_Frm01_M01_GESTIONE_DLL` | form master | master |
| `Msys_DF14_Frm01_S01_ELENCO_DLL` | sottoform | secondaria |

Il dettaglio di ogni oggetto (nome esteso e attività) sta nella proprietà **Description** dell'oggetto e nella sezione generata del master plan del microprogetto.

---

## Come navigare

1. Da questa pagina, apri il master plan del microprogetto che ti interessa (livello 3).
2. Nel master plan, la sezione generata elenca gli oggetti (livello 4) con nome e descrizione.
3. Le regole che valgono per tutti i livelli stanno nelle [REGOLE DI PROGRAMMAZIONE](MSYS_00_CLAUDE_REGOLE.html).

## Manutenzione

Questa guida va aggiornata quando cambia la struttura. Un elenco generato dalle cartelle reali (come per gli oggetti) eviterebbe che si disallinei: è il prossimo passo, dopo lo spostamento.
