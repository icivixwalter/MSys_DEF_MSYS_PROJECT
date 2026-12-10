# MSYS 07 - Guida alla consultazione (livello 0)

> Sorgente: si modifica SOLO questo file `.md`, l'`.html` si rigenera con `GENERA_MASTER_PLAN.bat`.
> **Ultimo aggiornamento: 08/12/2026.** Pagina di partenza per chiunque (utente o assistente) debba capire il progetto. Non ripete le regole: indica dove stanno e cosa significano i codici.
> Torna al [Master plan generale](MSYS_00_MASTER_PLAN.md) - regole complete in [REGOLE DI PROGRAMMAZIONE](MSYS_00_CLAUDE_REGOLE.html).

## 1 Da dove partire: domanda -> pagina

| Domanda | Dove si trova la risposta |
|---|---|
| Come si chiama un oggetto nuovo? Quali regole di nome? | [REGOLE DI PROGRAMMAZIONE](MSYS_00_CLAUDE_REGOLE.html) sez. 2 e [#02b](MSYS_00_MASTER_PLAN.md#02b-regole-di-programmazione-e-i-4-livelli-di-codice); codici in sezione 2 di questa pagina |
| Quali regole generali valgono per tutti i microprogetti? | [#01b](MSYS_00_MASTER_PLAN.md#01b-regole-generali-valide-per-tutti-i-microprogetti): R1-R9 e lista di controllo prima di modificare |
| Come si aprono i microprogetti con Claude Code da Windows Terminal? Come si aggiunge un profilo? | [MSYS_08 Profili Windows Terminal](MSYS_08_PROFILI_WINDOWS_TERMINAL.md), `AGGIORNA_PROFILI_WT.bat` |
| Cosa fa ogni bat collettivo (pull, push, salvataggi, master plan)? | [MSYS_06 Operazioni collettive](MSYS_06_OPERAZIONI_COLLETTIVE.md), navigatore `NAVIGATORE_N01_PRINCIPALE.bat` |
| Come si fa una modifica a un microprogetto? | [#01c Workflow](MSYS_00_MASTER_PLAN.md#01c-workflow-procedure-e-cartelle) (W1-W5) |
| Chi usa un oggetto o una tabella di un altro microprogetto? | [MSYS_05 Struttura e collegamenti](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md) |
| Quali database esistono, quanti oggetti, quali sono doppi? | [MSYS_01 Inventario](MSYS_01_INVENTARIO.md) |
| Il progetto compila? Ci sono collegamenti rotti? | [MSYS_03 Collaudo](MSYS_03_COLLAUDO.md), lanciato da `COLLAUDO_MSYS.bat` |
| Quali collegamenti puntano fuori da MSYS? | [MSYS_04](MSYS_04_COLLEGAMENTI_FUORI_MSYS.md) |
| Un microprogetto fornisce un servizio a un altro? | [#01d Servizi tra microprogetti](MSYS_00_MASTER_PLAN.md#01d-servizi-tra-microprogetti-come-si-offrono-e-come-si-usano) (R8) |
| Cosa posso prendere dai microprogetti e cosa no (clienti)? | [#01 Finalita'](MSYS_00_MASTER_PLAN.md#01-finalita) e W4: ai clienti solo le classi di TB12 |
| Quali sono le cartelle e i file di ogni livello? | [#02 Struttura](MSYS_00_MASTER_PLAN.md#02-struttura-cartella-master-e-microprogetti) e [MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md) |
| Cosa e' stato deciso, cosa e' ancora aperto? | [#11 Decisioni aperte](MSYS_00_MASTER_PLAN.md#11-decisioni-aperte) e [#12 Aggiornamenti](MSYS_00_MASTER_PLAN.md#12-aggiornamenti-per-anno-e-data) |
| I manifest casa e ufficio sono uguali? | [#14 Confronto hash](MSYS_00_MASTER_PLAN.md#14-confronto-hash-tra-ufficio-e-casa) |
| Cosa e' il microprogetto X e a cosa serve? | [MSYS_04 mappa dei microprogetti](MSYS_00_MASTER_PLAN.md#04-mappa-dei-microprogetti) e il master plan di X, dal menu a sinistra |

## 2 Glossario dei codici

### 2.1 Codici di progetto e microprogetto

| Codice | Significato | Esempi |
|---|---|---|
| `MSY` | progetto MSYS (primo elemento del nome degli oggetti) | `MSY_TB30_T01FRM_M01_LAVORI` |
| `MSys_<COD>` | microprogetto: cartella di livello 2 e database `MSys_<COD>.mdb` | `MSys_DF14`, `MSys_TB30` |
| `DFxx` | definizione: valori (dizionari) che alimentano i campi dei `TBxx`; modello da copiare (`MSys_DF00`) | `MSys_DF14` |
| `TBxx` | archivio di dati, numero progressivo e univoco (non serve sia sequenziale) | `MSys_TB30`, `MSys_TB99_LINK` |
| `UTxx` | utilita' riusabili (ridimensionamento form, classi di servizio); non sono dati | - |
| `DEF` | modello di riferimento per tutti i progetti: solo form master e modelli da copiare | `MSys_DEF_FORM_MASTER` |
| `TREEVIEW` | microprogetto di navigazione ad albero | `MSys_TREEVIEW` |
| `ATTIVA_GEST` | livello 1, applicazione MASTER con la form `AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER` | `MSYS_ATTIVA_GEST` |
| `GE_` | front-end (oggetti) del microprogetto, accanto al back-end `MSys_<COD>.mdb` | `GE_MSys_DF14.mdb` |

### 2.2 Schema dei nomi degli oggetti Access

Schema: `<PROGETTO>_<MICRO>_T<NN><TIPO>_<RUOLO><NN>_<NOME>`, massimo 64 caratteri.

| Parte | Significato | Valori |
|---|---|---|
| `PROGETTO` | progetto proprietario | `MSY` |
| `MICRO` | microprogetto | `TB30`, `DF14` |
| `T<NN>` | tabella di riferimento (2 cifre) | `T01` = tabella 1 del microprogetto |
| `TIPO` | tipo oggetto (3 lettere, maiuscolo) | vedi 2.3 |
| `RUOLO` | ruolo nella gerarchia (1 lettera) | vedi 2.4 |
| `NN` | progressivo a due cifre | `01`, `02` |
| `NOME` | breve, maiuscolo, parole separate da `_` | `LAVORI` |

### 2.3 Tipi di oggetto

| Tipo | Oggetto | Ruolo tipico |
|---|---|---|
| `SEL` | query di selezione | `G` |
| `UPD` | query di aggiornamento | `G` |
| `DEL` | query di cancellazione | `G` |
| `INS` | query di inserimento | `G` |
| `FRM` | form | `M` o `S` |
| `RPT` | report | `M` o `S` |
| `MDL` | modulo standard | `G` |
| `CLS` | classe (es. classi di base TB12) | `G` |

### 2.4 Ruoli

| Ruolo | Significato | Usato per |
|---|---|---|
| `M` | master: oggetto principale | form, report |
| `S` | sottoggetto: sottoform, sotto-report | form, report |
| `G` | generico, senza gerarchia | query, moduli, classi |

### 2.5 Nomi di tabella

Schema: `Msys_<MICRO>_Tbl<NN>_<NOME>`, numerazione progressiva nel microprogetto. Tabelle di supporto con nomi espliciti: `MASTER`, `OBJECT_MAPP`, `TMP`. Esempi: `Msys_TB30_Tbl01_MASTER`, `Msys_DF14_Tbl01_DLL`.

### 2.6 Filtri che il nome permette

| Filtro | Estrae |
|---|---|
| `MSY_*` | tutto il progetto MSYS |
| `MSY_TB30_*` | tutto il microprogetto TB30 |
| `*_T01*` | tutto cio' che e' collegato alla tabella 1, di qualunque progetto |
| `*_T01SEL*` | tutte le select della tabella 1 |
| `MSY_*_T01FRM_M*` | le form master della tabella 1 di MSYS |

## 3 Come nominare un oggetto nuovo (checklist)

1. Decidere il microprogetto (#04) e il progetto (`MSY`).
2. Scegliere la tabella di riferimento `T<NN>` e il tipo (2.3) e il ruolo (2.4).
3. Comporre il nome con lo schema 2.2 e controllare che sia sotto 64 caratteri.
4. Scrivere la **Description** dell'oggetto: nome esteso e attivita'. Senza Description non e' accettato (le regole chiedono che ogni oggetto ce l'abbia).
5. Se e' codice: il sorgente va in testo dentro `OBJECT\` (solo `.cls .bas .frm .md .bat .ps1`).
6. Aggiornare l'inventario e il master plan del microprogetto (generati dagli strumenti, non a mano).

## 4 Incoerenze aperte (da chiudere)

Queste sono note: non si correggono da sole. Ogni voce dice dove sta il problema e chi decide.

| # | Incoerenza | Dove | Azione proposta |
|---|---|---|---|
| 1 | Lo schema dichiara il progetto `MSY_`, ma gli oggetti reali di `MSys_DF14` usano `Msys_DF14_...` | [REGOLE DI PROGRAMMAZIONE](MSYS_00_CLAUDE_REGOLE.html) sez. 6 e #02b | riallineare quando si toccano gli oggetti, con la tabella di corrispondenza (regola della sezione 2.6 delle regole) |
| 2 | La W5 cita la cartella `MSys_AA_PROJECT_E_MASTER_PLAN`, che non esiste piu' | [#01c W5](MSYS_00_MASTER_PLAN.md#01c-workflow-procedure-e-cartelle) | correggere il percorso in `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\` |
| 3 | Il master plan generale cita `MSYS_ATTIVA_GEST\OBJECT\MASTER_PLAN\...` come base di partenza; nella radice MSYS non compare una cartella con quel nome (da verificare) | [#00 header](MSYS_00_MASTER_PLAN.md) | verificare il percorso attuale e aggiornare |
| 4 | Non tutti i percorsi di `STRUMENTI\` sono aggiornati nel master plan generale dopo la riorganizzazione dell'08/12/2026 | [MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md), [#13](MSYS_00_MASTER_PLAN.md#13-collaudo-e-strumenti-di-controllo) | verifica periodica, con la lista di `STRUMENTI\` |
| 5 | Il bat `git_CANCELLA_TUTTE_LE_DIRECTORY.bat` (08_BAT) chiede di lanciare prima `DOS_ATTIVA_TUTTI_GIT.bat`, eliminato l'08/12/2026: il bat va riverificato prima di ogni uso | [MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md) sez. 3 | decidere se riscriverlo o eliminarlo |
| 6 | `MSys_DF14` usa ancora i nomi del periodo precedente | [#02b](MSYS_00_MASTER_PLAN.md#02b-regole-di-programmazione-e-i-4-livelli-di-codice) | riallineamento allo schema 2.2 quando si toccano gli oggetti |
