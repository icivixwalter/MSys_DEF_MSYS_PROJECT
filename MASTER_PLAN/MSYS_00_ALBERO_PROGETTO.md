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

> La regola dei nomi sta solo nelle **[REGOLE DI PROGRAMMAZIONE (CLAUDE.md)](MSYS_00_CLAUDE_REGOLE.html#2-nomi-codici-e-struttura)**. Qui c'è la sintesi dei quattro codici, con il link alla spiegazione completa.

**I quattro codici di ogni nome** (schema v2, [sezione 2.6](MSYS_00_CLAUDE_REGOLE.html#2-6-1-i-quattro-codici): proposta da approvare; fino ad allora vale la [sezione 2.3](MSYS_00_CLAUDE_REGOLE.html#2-3-schema-del-nome)).

`<PROGETTO>_<ARCHIVIO>_<TIPO>_<ALBERO>_<NOME>`

| Codice | In una riga | Spiegazione |
|---|---|---|
| **1 PROGETTO** | il progetto: `MSY` MSYS, `LTT` lotti, `LLPP` lavori pubblici, `CDM` condominio | [2.6.1](MSYS_00_CLAUDE_REGOLE.html#2-6-1-i-quattro-codici) |
| **2 ARCHIVIO** | l'archivio dei dati: `DFnn` definizioni, `TBnn` archivi, `UTnn` utilità | [2.6.1](MSYS_00_CLAUDE_REGOLE.html#2-6-1-i-quattro-codici) |
| **3 TIPO** | l'oggetto Access: `Tbl`, `QrySlc`, `QryDlt`, `Frm`, `Rpt`, `Mdl`, `Cls` | [2.6.2](MSYS_00_CLAUDE_REGOLE.html#2-6-2-codice-tipo) |
| **4 ALBERO** | la gerarchia: `1` master, `11` detail, `111` sotto-detail, `G01` indipendente | [2.6.3](MSYS_00_CLAUDE_REGOLE.html#2-6-3-codice-albero-master-e-detail-fino-a-5-livelli) |

Esempio: `LLPP_TB03_QrySlc_1_ARCHIVIO_GESTIONI` = lavori pubblici, archivio TB03, query di selezione, master 1, archivio gestioni.

Estrazione degli oggetti con i filtri: [2.6.4](MSYS_00_CLAUDE_REGOLE.html#2-6-4-estrazione-con-i-filtri-di-access). Decisioni ancora aperte: [2.6.8](MSYS_00_CLAUDE_REGOLE.html#2-6-8-decisioni-aperte-da-prendere-prima-dell-approvazione).

Il dettaglio di ogni oggetto (nome esteso e attività) sta nella proprietà **Description** dell'oggetto e nella sezione generata del master plan del microprogetto.

---

## Come navigare

1. Da questa pagina, apri il master plan del microprogetto che ti interessa (livello 3).
2. Nel master plan, la sezione generata elenca gli oggetti (livello 4) con nome e descrizione.
3. Le regole che valgono per tutti i livelli stanno nelle [REGOLE DI PROGRAMMAZIONE](MSYS_00_CLAUDE_REGOLE.html).

## Manutenzione

Questa guida va aggiornata quando cambia la struttura. Un elenco generato dalle cartelle reali (come per gli oggetti) eviterebbe che si disallinei: è il prossimo passo, dopo lo spostamento.
