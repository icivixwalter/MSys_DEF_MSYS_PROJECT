# MSYS - Regole di programmazione Access (livello 00)

Queste regole valgono per tutti i progetti della famiglia MSYS (microprogetti DFxx, TBxx, UTxx e progetti cliente). Sono le regole d'oro: tutto il resto deve conformarsi a queste.

---

## 0. Sintesi (leggere prima)

1. **Ogni oggetto appartiene a un progetto e a un microprogetto.** Il nome lo dice sempre.
2. **Il nome segue un solo schema:**
   `<PROGETTO>_<MICRO>_T<NN><TIPO>_<RUOLO><NN>_<NOME>`
3. **Le tabelle** usano lo schema `Tbl` (vedi sezione 3).
4. **Il codice va in testo puro**: solo `.cls .bas .frm .md .bat .ps1` in `OBJECT\`. Niente `.mdb`, `LOGS`, `BACKUP`, `.ldb` nel versionamento e nell'hash.
5. **Lunghezza massima 64 caratteri**: il nome lungo va nel tab NOTE o nella documentazione.
6. **Solo a 64 bit.** Ogni `Declare` ha `PtrSafe`; handle e puntatori sono `LongPtr`. Il collaudo non prova il codice a 32 bit (sezione 4b).

### Flusso di lavoro in sintesi

```
DFxx (valori di definizione)
   │  alimentano i campi
   ▼
TBxx (archivi di dati)        ← tabelle Tbl, con codice progressivo univoco
   │  collegate tramite
   ▼
Msys_TB99_LINK (catalogo)
   │
   ▼
Oggetti di servizio: T01SEL, T01FRM, T01RPT, T01MDL, T01CLS
   │  nome completo: PROGETTO_MICRO_T<NN>TIPO_RUOLO<NN>_NOME
   ▼
Codice puro in OBJECT\  ──►  hash di confronto in 05_HASH  ──►  GitHub
```

---

## 1. Progetto e microprogetto

Ogni progetto ha un **codice di progetto** e ogni microprogetto un **codice di microprogetto**.

| Campo | Esempi | Dove si definisce |
|---|---|---|
| Progetto (`PROGETTO`) | `MSY`, `LLP`, `CND` | tabella `DFxx` dei codici progetto |
| Microprogetto (`MICRO`) | `DF14`, `TB30`, `UT01` | nome della cartella di livello 2 |

Codici riservati di microprogetto:

| Codice | Uso |
|---|---|
| `DFxx` | definizione: valori (dizionari) usati nei campi dei `TBxx`; è anche il modello da ricopiare con i bat |
| `TBxx` | archivio di dati. Numero progressivo e univoco, non necessariamente sequenziale (TB10, TB28, TB30 sono validi). Nome significativo |
| `UTxx` | utilità riusabili (es. ridimensionamento form, classi di servizio). Non sono dati |
| `DEF` | modello di riferimento per tutti i progetti: solo form master e modelli da copiare |

---

## 2. Nome degli oggetti Access

### 2.1 Schema

`<PROGETTO>_<MICRO>_T<NN><TIPO>_<RUOLO><NN>_<NOME>`

| Parte | Significato | Esempio |
|---|---|---|
| `PROGETTO` | progetto proprietario | `MSY` |
| `MICRO` | microprogetto | `TB30` |
| `T<NN>` | tabella di riferimento (2 cifre) | `T01` |
| `TIPO` | tipo oggetto (3 lettere, maiuscolo) | `SEL`, `FRM` |
| `RUOLO` | ruolo nella gerarchia (1 lettera) | `M`, `S`, `G` |
| `NN` | progressivo a due cifre | `01` |
| `NOME` | breve, maiuscolo, parole separate da `_` | `LAVORI` |

### 2.2 Ruoli

| Ruolo | Significato | Usato per |
|---|---|---|
| `M` | master (oggetto principale) | form, report |
| `S` | sottoggetto (sottoform, sotto-report) | form, report |
| `G` | generico, senza gerarchia | query, moduli, classi |

### 2.3 Tipi

| Tipo | Oggetto | Ruolo tipico |
|---|---|---|
| `SEL` | query di selezione | `G` |
| `UPD` | query di aggiornamento | `G` |
| `DEL` | query di cancellazione | `G` |
| `INS` | query di inserimento | `G` |
| `FRM` | form | `M` o `S` |
| `RPT` | report | `M` o `S` |
| `MDL` | modulo standard | `G` |
| `CLS` | classe | `G` |

### 2.4 Esempi

| Oggetto | Nome |
|---|---|
| tabella 1 di TB30 | `Msys_TB30_Tbl01_MASTER` |
| query di selezione generica sulla tabella 1 | `MSY_TB30_T01SEL_G01_MASTER` |
| form master della tabella 1 | `MSY_TB30_T01FRM_M01_LAVORI` |
| sottoform della master | `MSY_TB30_T01FRM_S01_ELENCO` |
| seconda sottoform | `MSY_TB30_T01FRM_S02_DETTAGLIO` |
| report master | `MSY_TB30_T01RPT_M01_STAMPA` |
| sotto-report | `MSY_TB30_T01RPT_S01_RIGHE` |
| modulo di servizio | `MSY_TB30_T01MDL_G01_CONTROLLO` |
| classe | `MSY_UT02_T01CLS_G01_FILE` |

### 2.5 Filtri che il nome permette

| Filtro | Estrae |
|---|---|
| `MSY_*` | tutto il progetto MSYS |
| `MSY_TB30_*` | tutto il microprogetto TB30 |
| `*_T01*` | tutto ciò che è collegato alla tabella 1, di qualunque progetto |
| `*_T01SEL*` | tutte le select della tabella 1 |
| `MSY_*_T01FRM_M*` | le form master della tabella 1 di MSYS |

### 2.6 Regole aggiuntive

- Il nome completo non supera **64 caratteri** (limite di Access).
- Il significato lungo va nella proprietà **Description** dell'oggetto Access (nessun limite di 64 caratteri) e, da lì, nel master plan.
- Ogni oggetto deve avere una Description: nome esteso e attività.
- Il master plan del microprogetto si genera da uno script che legge i database: non si scrive a mano.
- Gli oggetti già esistenti si rinominano solo quando vengono toccati, con una tabella di corrispondenza, per non rompere riferimenti e catalogo `Msys_TB99_LINK`.
- Per le tabelle: `Msys_<MICRO>_Tbl<NN>_<NOME>` (la tabella è già identificata dal numero, il progetto è implicito nel microprogetto).

---

## 3. Tabelle

- Nome: `Msys_<MICRO>_Tbl<NN>_<NOME>`.
- Numerazione progressiva dentro il microprogetto.
- Tabelle di supporto per un flusso di lavoro hanno nomi espliciti (`MASTER`, `OBJECT_MAPP`, `TMP`).
- Il numero di tabella (`T<NN>`) negli altri oggetti si riferisce a questa `Tbl<NN>`.

---

## 4. Sorgenti di testo (codice puro)

Ogni microprogetto conserva in `OBJECT\` (e sottocartelle) solo il codice in testo:

- `.cls`, `.bas`, `.frm`, `.md`, `.bat`, `.ps1`

Restano fuori dal versionamento e dall'hash: `.mdb`, `LOGS\`, `BACKUP_*`, `.ldb`.

Ogni microprogetto ha anche il suo **progetto Sublime Text** nella radice della cartella (`Project_<CARTELLA>.sublime-project`), per tenere i readme e i file `.md` locali. Non e' codice: sta fuori da `OBJECT\`.

---

## 4b. Codice a 64 bit

Office e' a 64 bit: il codice si scrive e si modifica **solo a 64 bit**.

- Ogni `Declare` verso le API di Windows ha `PtrSafe`. Senza, la compilazione di **tutto** il database fallisce.
- Handle e puntatori (hWnd, hFile, VarPtr...) sono `LongPtr`, anche nelle variabili che li contengono.
- Il ramo `#If VBA7` / `#Win64` e' quello compilato. Il ramo `#Else` (32 bit) non si tocca e non si testa.
- Il collaudo (`M` poi `C`) non prova il 32 bit: un `Declare` senza `PtrSafe` fuori dai blocchi `#If` e' codice a 32 bit puro, il database viene **escluso** dalla compilazione e segnalato a parte in `MSYS_03_COLLAUDO`.
- Ogni modifica al codice segue queste regole e il controllo del collaudo a 64 bit.

## 5. Hash di confronto (`05_HASH`)

- Calcolato solo sui file della sezione 4.
- Il risultato è un **manifest** (un hash per file) più un hash totale.
- I fine riga vanno normalizzati (CRLF o LF uguale) prima del calcolo.
- La cartella `05_HASH` non entra nel calcolo di se stessa.

---

## 6. Esempio di riferimento

`MSys_DF14` applica già parte di queste regole:
- tabella `Msys_DF14_Tbl01_DLL`;
- form `Msys_DF14_Frm01_S01_ELENCO_DLL` e `Msys_DF14_Frm01_M01_GESTIONE_DLL`.

Da adeguare allo schema della sezione 2 quando si rinomina il progetto: `MSY_DF14_T01FRM_S01_ELENCO` e così via.

---

## 7. Esempi pratici di costruzione

Tre esempi sul microprogetto `MSys_DF14`, collegati in catena: **query di servizio -> form con sottoform -> report**. Ogni esempio usa i nomi dello schema della sezione 2; quelli attuali di DF14 vanno riallineati quando si toccano (vedi [MSYS_07](MSYS_07_GUIDA_CONSULTAZIONE.md), incoerenza 6).

Regole valide per tutti gli esempi:
- ogni oggetto ha la **Description** (nome esteso e attività), senza la quale non è accettato;
- il nome completo sta sotto i 64 caratteri;
- non si copia una form o una query in un altro microprogetto: si usa il servizio o si collegano i dati (R1, R3, R8);
- dopo la modifica: compilazione, poi `MSYS_GESTIONE_ATTIVITA.bat` (M, poi M: rigenera microprogetti) per aggiornare la tabella degli oggetti.

### Esempio 1 - Query di selezione di servizio

Serve alle form e ai report per avere l'elenco delle librerie, senza ripetere il SQL in ogni oggetto.

| Passo | Cosa fare |
|---|---|
| 1 | Crea una query nel database del microprogetto con origine la tabella `Msys_DF14_Tbl01_DLL`. Oggi DF14 ha un solo file (`MSys_DF14.mdb`); quando si separa il front-end, la query va nel `GE_MSys_DF14.mdb` |
| 2 | Nome: `MSY_DF14_T01SEL_G01_DLL_ELENCO` (tipo `SEL`, ruolo `G`, progressivo `01`) |
| 3 | SQL, solo lettura: `SELECT * FROM Msys_DF14_Tbl01_DLL ORDER BY <campo nome>;` (il nome del campo si prende dalla struttura della tabella: non e' indicato qui perche' va verificato nel database) |
| 4 | Description: `Elenco delle librerie DLL registrate, in ordine di nome. Origine dati delle form e dei report di DF14.` |
| 5 | Controllo: aprila, deve mostrare le righe della tabella, senza errori |

Una query di sola selezione non modifica i dati: per aggiornare, inserire o cancellare servono query separate con il tipo `UPD`, `INS` o `DEL`.

### Esempio 2 - Form master con sottoform

Mostra le librerie in una form master (la gestione) e un elenco nella sottoform.

| Passo | Cosa fare |
|---|---|
| 1 | Sottoform: origine = query `MSY_DF14_T01SEL_G01_DLL_ELENCO`; nome `MSY_DF14_T01FRM_S01_ELENCO_DLL` (ruolo `S`); Description: `Elenco delle librerie DLL, figlio della gestione.` |
| 2 | Master: origine = tabella `Msys_DF14_Tbl01_DLL`; nome `MSY_DF14_T01FRM_M01_GESTIONE_DLL` (ruolo `M`); Description: `Gestione delle librerie DLL di DF14: scelta, modifica, nuova libreria.` |
| 3 | Collega master e sottoform sul campo chiave (proprietà Collega campi master / Collega campi figlio) |
| 4 | Nella sottoform si lavora solo sulla vista: le modifiche ai dati passano dalla tabella o dalle query `UPD`/`INS` |
| 5 | Controllo: sfoglia le librerie dal master, la sottoform deve seguire la riga selezionata |

Oggi in DF14 esistono `Msys_DF14_Frm01_M01_GESTIONE_DLL` e `Msys_DF14_Frm01_S01_ELENCO_DLL`: sono le stesse due form, con il nome vecchio.

### Esempio 3 - Report con sotto-report

Stampa l'elenco delle librerie con il dettaglio delle righe.

| Passo | Cosa fare |
|---|---|
| 1 | Report master: origine = query `MSY_DF14_T01SEL_G01_DLL_ELENCO` (si riusa il servizio, non si copia il SQL); nome `MSY_DF14_T01RPT_M01_STAMPA_DLL` (ruolo `M`); Description: `Stampa dell'elenco delle librerie DLL di DF14.` |
| 2 | Sotto-report: origine = una query di selezione dedicata, da creare, per esempio `MSY_DF14_T01SEL_G02_DLL_RIGHE`; nome `MSY_DF14_T01RPT_S01_RIGHE_DLL` (ruolo `S`); Description: `Righe di dettaglio di ogni libreria, figlio della stampa.` |
| 3 | Collega i due report sul campo chiave, come per le form |
| 4 | Controllo: anteprima di stampa con due o tre librerie, verificando che il dettaglio sia sotto ciascuna |

Se la stampa serve anche ad altri microprogetti, non si copia il report: si decide nel proprietario (R1) e si usa il servizio (R8).
