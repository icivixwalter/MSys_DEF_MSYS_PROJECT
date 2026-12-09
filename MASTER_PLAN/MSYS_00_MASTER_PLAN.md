# Master Plan MSYS

> Sorgente del master plan: si modifica SOLO questo file `.md`, l'`.html` si rigenera con `GENERA_MASTER_PLAN.bat`.
> **Ultimo aggiornamento: 08/12/2026** - **collaudo MSYS: 36 database su 36 senza problemi** (#12, #13); operazioni collettive in pagina separata ([MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md)) con regola R9, salvataggi aggiornati (06_SALVATAGGI). Precedente 06/12/2026 - servizi tra microprogetti (#01d), menu ad albero unico con macro e micro struttura, R8 servizi tra microprogetti e promemoria in tutti i microprogetti; livelli top down, workflow, struttura navigabile, tolte 401/402/501/502 (dettaglio in [#12 Aggiornamenti](#12-aggiornamenti-per-anno-e-data)).
> Versione 0.4 del 08/12/2026. Versione 0.3 del 06/12/2026. Versione 0.1 del 22/11/2026. Inventario automatico dei database: [MSYS_01_INVENTARIO](MSYS_01_INVENTARIO.md).
> Base di partenza: `MSYS_ATTIVA_GEST\OBJECT\MASTER_PLAN\Master Plan MSys.md` (grammatica dei nomi completa) e
> `MSys_TB99_LINK\MASTER_PLAN\MSys_TB99_00_MASTER_PLAN.md` (catalogo dei collegamenti).

| Pagine del master plan generale | |
|---|---|
| [MSYS_00 Master plan](MSYS_00_MASTER_PLAN.md) | regole generali, livelli, workflow, mappa, piano, decisioni, aggiornamenti |
| [MSYS_08 Profili Windows Terminal](MSYS_08_PROFILI_WINDOWS_TERMINAL.md) | **profili ACCESS** di Windows Terminal: dove stanno i file, i sette profili (cartella, colore, guid), come installarli con `AGGIORNA_PROFILI_WT.bat` e come aggiungerne uno |
| [MSYS_07 Guida alla consultazione](MSYS_07_GUIDA_CONSULTAZIONE.md) | **da qui si parte**: domanda -> pagina, glossario dei codici (progetto, microprogetto, DF/TB/UT, tipi e ruoli degli oggetti), checklist per nominare un oggetto, incoerenze aperte |
| [MSYS_06 Operazioni collettive](MSYS_06_OPERAZIONI_COLLETTIVE.md) | **navigatore `MSYS_GESTIONE_ATTIVITA.bat`**: cosa fa ogni voce (STATO, PULL, PUSH, MANIFESTI, MASTER PLAN, SALVATAGGI), dove scrive, condizioni, sequenza di lavoro |
| [MSYS_05 Struttura e collegamenti](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md) | **struttura navigabile delle cartelle**: attivita' e master plan di ogni microprogetto; chi prende tabelle da chi |
| [MSYS_03 Collaudo](MSYS_03_COLLAUDO.md) | compilazione, riferimenti, 64 bit, dimensioni di ogni database |
| [MSYS_04 Collegamenti fuori MSYS](MSYS_04_COLLEGAMENTI_FUORI_MSYS.md) | tabelle collegate alla vecchia cartella `MSYS_OGGETTI` |
| [MSYS_01 Inventario](MSYS_01_INVENTARIO.md) | oggetti di ogni database |
| [MSYS_02 Collegamenti tolti](MSYS_02_COLLEGAMENTI_TOLTI.md) | storico della pulizia del 22/11/2026 |

## 00 Come aggiornare o ricostruire MSYS (da leggere per primo)

> **Caso 1 - la cartella MSYS c'e' gia' (aggiornamento):** nel navigatore `MSYS_GESTIONE_ATTIVITA.bat` scegli `G` poi `P` (pull collettivo). Aggiorna la radice (navigatore e file liberi) e ogni repository dei microprogetti in `02_MODELLO_DF`, `03_ARCHIVI_TB`, `04_TREEVIEW`, `05_HASH`, `08_BAT`. Crea le cartelle di livello mancanti. Non cancella niente.

> **Caso 2 - ricostruzione da zero (voce `Z` del navigatore):** tutta la procedura, passo per passo, e' nella sezione **00b NAVIGATORE** qui sotto.

**Cosa torna da GitHub** in entrambi i casi: codice, bat, master plan generati, manifest hash, navigatore. **Cosa non torna**: database `.mdb`, archivi `.7z`, log `LOG_*.txt`, cartelle `LOGS` e `BACKUP_*`.

## 00b NAVIGATORE: ricostruzione di tutto da GitHub

Questa sezione descrive la procedura completa per ricostruire la cartella MSYS da zero, sia sul PC di casa sia su quello dell'ufficio. Il navigatore e' il file `MSYS_GESTIONE_ATTIVITA.bat`; la voce da usare e' **Z - RICOSTRUZIONE DA ZERO**.

**Cosa serve**: Access chiuso; Git installato; accesso a GitHub (`icivixwalter`).

**Dove deve stare il navigatore**: fuori dalla cartella MSYS. Sono ammessi due posti:
1. `C:\CASA\LINGUAGGI\ACCESS\PROGETTI_MDB\` (la cartella che contiene MSYS);
2. una cartella qualunque di prova, per esempio `tmp` o il desktop.

Dentro la cartella MSYS (anche in una sottocartella) la voce Z si blocca e non fa nulla.

**Passi che fai tu, a mano, PRIMA di Z** (il navigatore non rinomina niente):
1. rinomina la cartella MSYS originale `C:\CASA\LINGUAGGI\ACCESS\PROGETTI_MDB\MSYS` in **MSYS2**;
2. crea una cartella nuova e **vuota** chiamata `MSYS`, nella stessa `PROGETTI_MDB`.

Se la cartella MSYS non c'e' o non e' vuota, Z si blocca e ti dice cosa fare. Nessun file viene toccato.

**Lancio**: apri il navigatore, scegli `Z`, leggi l'aiuto e digita `SI` due volte. Il navigatore fa, in ordine:
1. controlla che Access sia chiuso;
2. clona il repository `MSYS_RADICE` dentro la cartella MSYS vuota (navigatore, file liberi, questa pagina);
3. clona `MSys_DEF_MSYS_PROJECT` (script e master plan) in `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT`;
4. con lo script `RICOSTRUISCI_LIVELLI.ps1` clona tutti gli altri repository elencati in `struttura_repository.txt` e crea i livelli di cartelle;
5. se tutto va bene, la nuova MSYS e' pronta.

**Se qualcosa fallisce**: la cartella nuova diventa `MSYS_FALLITA_data-ora` (puoi cancellarla a mano). Per tornare com'era rinomina **MSYS2** di nuovo in **MSYS**, a mano.

**Dopo la ricostruzione** (passi a mano):
1. copia nella nuova MSYS i database `.mdb` e gli archivi `06_SALVATAGGI` che hai in `MSYS2`: da GitHub **non tornano**;
2. lancia il collaudo: navigatore `M` poi `C`;
3. controlla che tutto sia allineato a GitHub: navigatore `G` poi `T`;
4. quando sei sicuro che sia tutto a posto, manda `MSYS2` nel cestino **a mano**. Il navigatore non la cancella mai.

**Cosa torna da GitHub**: codice, bat, master plan generati, manifest hash, navigatore.
**Cosa non torna**: database `.mdb`, archivi `.7z`, log `LOG_*.txt`, cartelle `LOGS` e `BACKUP_*`.

Se preferisci fare i passi uno per uno senza il navigatore:
1. crea la cartella MSYS vuota (dopo aver rinominato l'originale in MSYS2);
2. dalla cartella `PROGETTI_MDB` clona la radice: `git clone https://github.com/icivixwalter/MSYS_RADICE.git MSYS`;
3. dentro MSYS lancia `MSYS_RICOSTRUISCI_DA_ZERO.bat`, che clona `MSys_DEF_MSYS_PROJECT` e poi gli altri repository.

## 01 Finalita'

MSYS e' il **progetto master** che gestisce gli oggetti Access (tabelle, query, form, report, macro, moduli e classi)
di se stesso e dei suoi microprogetti, e fa da **modello e supporto per altri progetti** dedicati ad altri argomenti
(lavori pubblici, banca, ...), che useranno gli stessi principi.

Principi:

- **Dall'alto verso il basso**: prima il master plan e le definizioni, poi le tabelle dei progetti specifici.
- **Un microprogetto = una sottocartella = un compito**, governati dalla **cartella principale MASTER** (`MSYS\`).
- Un errore in un microprogetto non deve bloccare gli altri: dati e oggetti restano separati.
- I dati non si copiano: si **collegano**. Gli oggetti si **trasferiscono** (esportazione/importazione).
- **MSYS gestisce solo Access e i suoi oggetti**; i progetti di altri argomenti ne riusano le regole e la base comune.
- **Le regole generali (#01b) valgono per tutti i microprogetti.** Il master plan di un microprogetto le applica e aggiunge
  solo le regole proprie: non le ripete e non le contraddice. Se serve un'eccezione, si decide qui e si scrive qui.

### MSYS lavora da solo: ai macroprogetti clienti vanno SOLO le classi (06/12/2026)

**Questa e' la regola piu' importante di MSYS.**

```
  MSYS  (questa cartella, sviluppato SOLO a casa)
  +-------------------------------------------------------------------+
  |  DF01..DF14, TB01..TB99, TREEVIEW, ATTIVA_GEST                    |
  |  form, query, report, macro, moduli, tabelle, form GESTIONI       |
  |  -> restano TUTTI dentro MSYS e servono SOLO a MSYS                |
  |                                                                   |
  |  TB12 = libreria di classi  MSys_TB12_Cls01_LOG ... cls05         |
  +-------------------------------|-----------------------------------+
                                  |  esportate da TB30: SOLO le classi TB12
                                  v
  MACROPROGETTI CLIENTI (in ufficio)   lavori pubblici (TB01_LLPP, TB02_LLPP, ...),
                                       condominio, spese casa, ...
  -> hanno le proprie form, query, tabelle; da MSYS ricevono solo le classi
```

1. **MSYS e' un sistema chiuso**: gestisce gli oggetti di Access con i suoi microprogetti. Nessuna form, query, report,
   macro, tabella o modulo di MSYS viene esportato nei macroprogetti clienti.
2. **Ai clienti si esportano solo le classi di TB12** (R4), con TB30. Sono l'unico "prodotto" di MSYS per l'esterno.
3. **MSYS non contiene oggetti dei clienti**: niente form, classi, query o macro di lavori pubblici, condominio ecc.
   dentro MSYS (tolti il 06/12/2026, vedi #12). Le cose generiche che servono a tutti diventano metodi delle classi TB12
   (es. aprire un file o una cartella: `MSys_TB12_Cls02_FILE.ApriFile` / `ApriCartella`).
4. **Dentro MSYS** i microprogetti possono condividere oggetti tra loro (es. la form GESTIONI di TB12 con il registro dei
   servizi): e' un uso interno a MSYS, con le regole R1-R3.
5. **Ogni macroprogetto cliente e' una cartella MASTER propria** (#09), con i suoi microprogetti e il suo master plan;
   i suoi oggetti si creano e si correggono li', non in MSYS.

### Perche' tanti microprogetti e non un unico database

- **Un unico .mdb con tutto MSYS e' fragile**: se si danneggia (compattazione fallita, corruzione del progetto VBA,
  un `Declare` che blocca la compilazione) si perde o si blocca tutto. Con i microprogetti un danno resta in un file solo.
- **Access non ha classi "forti"** come C++ o Rust. VBA ha l'incapsulamento (`Private`) ma non l'ereditarieta', ha un
  polimorfismo limitato (`Implements`), non ha spazi dei nomi (namespace) ne' moduli con parti private verso l'esterno: tutto il codice
  `Public` di un database e' visibile a tutto il resto e un errore di compilazione in un punto ferma l'intero progetto.
  La **separazione delle responsabilita'** che il linguaggio non garantisce si ottiene quindi con i **confini fisici**:
  ogni microprogetto e' un file, ha un **proprietario** e degli **clienti**.
- **Proprietario e clienti**: ogni microprogetto e' proprietario dei suoi oggetti; gli altri che li usano sono clienti e
  ricevono copie che non modificano (R1, R3).
- **MSYS serve solo a gestire Access**, per se stesso e per gli altri macroprogetti (lavori pubblici, banca, ...),
  **finche' Access non sara' sostituito da Rust**.

### Pensare gia' al passaggio a Rust

Le regole di MSYS sono scelte in modo che il passaggio sia una traduzione e non una riprogettazione:

| In MSYS (Access) | In Rust |
| --- | --- |
| microprogetto con una responsabilita' | crate (libreria o programma) |
| proprietario e clienti, dipendenze in una sola direzione | dipendenze tra crate in `Cargo.toml`, senza giri circolari |
| classe TB12 con metodi `Public` e dettagli `Private` | modulo con `pub` e parti private |
| classe che usa un oggetto `Cls01_LOG` privato (composizione, niente ereditarieta') | struct che contiene un logger; Rust non ha ereditarieta': usa composizione e trait |
| metodi che restituiscono `True`/`False` + `UltimoErrore` | `Result<T, E>` |
| tabelle nel back-end, collegate dai clienti | database separato (es. SQLite) letto dai crate |
| `VERSIONE` nelle classi | versione del crate |

Per questo: la **logica sta nelle classi**, non nel codice delle form (le form solo chiamano); i **dati stanno nelle
tabelle del back-end**, non nel codice; ogni classe ha un'**interfaccia documentata** nel master plan del suo microprogetto.

## 01b Regole generali valide per tutti i microprogetti

Decise il 06/12/2026 partendo dal lavoro su TB12. **Prima di ogni modifica a un microprogetto si controlla questa sezione**
(vedi la lista di controllo in fondo).

### R1 Responsabilita' e proprietario

- Ogni microprogetto ha **una sola responsabilita'** (TB12 = classi di base, TB30 = trasferimento oggetti, TB99 = collegamenti, ...).
- Ogni oggetto ha **un solo proprietario**: si crea e si corregge solo nel microprogetto che lo possiede.
  Le copie negli altri microprogetti **non si modificano mai a mano**: si corregge nel proprietario e si ritrasferisce.
- Si crea un nuovo microprogetto quando un pezzo serve a piu' clienti o ha una vita propria; ogni divisione in piu'
  aggiunge collegamenti e versioni da tenere allineati.

### R2 Dipendenze in una sola direzione

- Un microprogetto usa quelli "sotto" di lui (base comune TB12, definizioni DF) e mai il contrario.
- Nessun giro circolare (A usa B e B usa A).
- Un cliente **non apre** il database di un altro microprogetto per usarne il codice: ne riceve una copia (R3).
  Il riferimento VBA a un altro .mdb come libreria e' escluso: se quel file manca o si sposta, il cliente non compila piu'
  e il percorso cambia tra casa e ufficio.

### R3 Dati collegati, codice trasferito

- I **dati** si collegano (tabelle collegate, catalogo in TB99).
- Il **codice** (classi, moduli, form) si trasferisce con **TB30** dal proprietario ai clienti, sempre dopo una copia
  di sicurezza della destinazione.
- Verso i **macroprogetti clienti** (lavori pubblici, condominio, ...) si trasferiscono **solo le classi** `MSys_TB12_Cls*`
  (vedi R4 e "MSYS lavora da solo"). Form, query, moduli e tabelle di MSYS non escono da MSYS.
- Tra i **microprogetti di MSYS** si possono trasferire anche form e moduli (es. la form GESTIONI di TB12), sempre dal
  proprietario.

### R4 Classi della base comune (TB12)

1. `MSys_TB12_Cls01_LOG` non dipende da niente; le altre classi dipendono **solo** da `Cls01_LOG`.
2. Tutti i log passano da `Cls01_LOG` e finiscono in `<cartella del database in cui gira la classe>\Logs\`.
3. Le classi non bloccano il programma: restituiscono `True`/`False` e il motivo in `UltimoErrore`; i messaggi a video
   solo tramite la proprieta' `MostraAvvisi`.
4. I metodi di controllo ricevono il **punto di chiamata** (es. `"TB01_FrmElencoAtti.cmdAggiorna_Click #03.02#"`), che va nel log.
5. Solo percorsi relativi al database in cui girano (`CurrentProject.Path`), mai percorsi di altri progetti scritti nel codice.
6. Ogni classe ha la costante `VERSIONE`; TB30 la usa per trovare i clienti con classi vecchie.
7. Le classi lavorano sul database in cui girano: in TB12 sui file di TB12, nel cliente sui file del cliente.

### R5 Controllo prima dell'uso

Prima di usare un oggetto che potrebbe mancare (form di un altro microprogetto, query collegata, form MASTER non aperta)
il codice lo controlla con `MSys_TB12_cls05_GestioneOggettiAccess`: se manca o non e' pronto compare un avviso,
l'operazione si annulla e il log registra il punto di chiamata. Niente errori VBA davanti all'utente.

### R6 Documentazione di ogni microprogetto

**Principio: vista dall'alto e dettaglio, navigazione integrata, una spiegazione in un solo posto** (06/12/2026)

| | Master plan generale (livello 0) | Micro master plan (livello 1 e 2) |
|---|---|---|
| Contiene | la **vista dall'alto**: regole per tutti, livelli, mappa, workflow, collegamenti, decisioni, aggiornamenti | il **dettaglio** del microprogetto: oggetti, tabelle, form, classi, test, stato, decisioni proprie |
| Struttura visibile | la **macro struttura**: tutte le cartelle di MSYS ([MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md)) | la **micro struttura**: le cartelle e i database del microprogetto |
| Non contiene | il dettaglio interno di un microprogetto (una riga + link) | la spiegazione delle regole generali (solo il richiamo con il link) |
| Navigazione | dall'alto in basso | dal basso in alto, e verso gli altri microprogetti |

- **Menu ad albero unico** a sinistra in **tutte** le pagine (pulsante "☰ MSYS"): livello 0 (master plan generale, regole
  R1-R8, macro struttura, collaudo...), livello 1 (applicazione MASTER), livello 2 (ogni microprogetto con le sue sezioni e
  la sua **Struttura della cartella**). E' un solo file, `MASTER_PLAN\MSYS_MENU.js`, generato da `STRUMENTI\menu_msys.py`
  leggendo la mappa #04 e i titoli delle pagine: non si scrive a mano e non si ripete nelle pagine.
- **Ogni spiegazione sta in un solo posto**; altrove c'e' solo un link con una riga che dice di cosa si tratta. Se serve
  a piu' microprogetti sale nel generale; se serve a uno solo scende nel suo master plan.
- **Ogni master plan rende visibile la sua struttura**: il generale la macro struttura, ogni microprogetto la propria
  micro struttura (nel menu). La regola vale per tutti i microprogetti, anche per quelli nuovi.
- Ogni microprogetto ha `MASTER_PLAN\<COD>_00_MASTER_PLAN.md` (sorgente) e il suo `.html`, generato dal `.md`.
- Gli screenshot stanno in `MASTER_PLAN\IMMAGINI\`.
- Il master plan del microprogetto si apre dalla sua form principale con il pulsante **MASTER PLAN**
  (in TB12: `Msys_TB12_FILES_FrmM01_GESTIONI`), che mostra una descrizione al passaggio del mouse.
- Il master plan del microprogetto comincia con il **blocco dei richiami** alle regole generali: link a questo master
  plan, alla struttura delle cartelle, agli aggiornamenti e i **promemoria** delle regole da tenere a mente (es. R8), ognuno
  con una riga che dice cosa fa e il link alla spiegazione completa qui. Il blocco e' uguale per tutti e lo scrive
  `STRUMENTI\richiami_msys.py` (anche nelle schede dei microprogetti senza master plan): **la spiegazione sta solo qui**.

### R7 Nomi, 64 bit, salvataggi

Valgono #07 (nomi e 64 bit) e #08 (salvataggi). Un microprogetto si lavora in **un solo file** portato tra casa e ufficio
con GitHub: niente copie parallele (es. `_UFFICIO`) da riallineare a mano.

**Casa = sviluppo, ufficio = uso** (06/12/2026). Il PC dell'ufficio ha 4 GB di memoria (2 GB occupati da Windows 11):
Access li' e' troppo lento per sviluppare.

| | Casa | Ufficio |
| --- | --- | --- |
| Modifiche a oggetti, codice, master plan | **si', solo qui** | no |
| GitHub | commit e push | solo pull (GitHub prevale sulla copia locale) |
| Uso dei progetti (lavori pubblici, condominio, ...) | si' | si' |

Conseguenze:

- In ufficio non si fa commit: aprire un .mdb lo modifica comunque (Access riscrive il file), quindi il pull deve poter
  sovrascrivere la copia locale.
- MSYS deve essere **leggero**: database compattati, niente lavori pesanti all'avvio, front-end piccoli. Il collaudo (#13) e
  le dimensioni dell'inventario servono anche a questo.

### R8 Servizi tra microprogetti

**In breve**: un microprogetto che vuole usare la form o la funzione di un altro **non la copia**: **apre l'altro
microprogetto come programma separato** e gli passa un parametro (di solito il percorso del proprio database).
Il servizio resta in un solo posto, nel suo proprietario (R1), e tutti lo usano.

**Esempio**: mi trovo in **DF13** e voglio vedere tabelle, query, form, moduli e collegamenti di DF13 con la form di navigazione di
**TB99** (`Msys_TB99_LINK_FrmM02_GE_LINK`), senza importare in DF13 nessun oggetto di TB99.

```
  CLIENTE  (es. DF13)                                PROPRIETARIO DEL SERVIZIO  (es. TB99)
  pulsante "NAVIGA"                                  MSys_TB99_LINK.mdb
     |  apre un secondo Access con                       |  all'avvio legge il parametro: Command()
     |  msaccess.exe <TB99.mdb> /cmd <DF13.mdb>  ------> |  apre DF13 in SOLA LETTURA (DAO)
     |                                                   |  mostra la form di navigazione su DF13
  DF13 resta com'e': nessun oggetto copiato             chiudendo TB99 si torna a DF13
```

**Codice nel cliente** (poche righe, oppure il metodo `ApriServizio` di una classe TB12 quando ci sara'):

```vba
Private Sub cmdNaviga_Click()
    Dim tb99 As String
    tb99 = CurrentProject.Path & "\..\..\MSys_TB99_LINK\MDB\MSys_TB99_LINK.mdb"   ' percorso RELATIVO (casa e ufficio)
    If Len(Dir$(tb99)) = 0 Then MsgBox "Servizio TB99 non trovato: " & tb99, vbExclamation: Exit Sub   ' R5
    Shell """" & SysCmd(acSysCmdAccessDir) & "MSACCESS.EXE"" """ & tb99 & """ /cmd """ & CurrentProject.FullName & """", vbNormalFocus
End Sub
```

**Nel proprietario**: all'avvio legge `Command()`; se contiene il percorso di un database, apre la form del servizio
su quel database, **solo in lettura**; se e' vuoto si comporta come sempre.

**Regole**

1. **Niente copie**: form, query e moduli del servizio restano solo nel proprietario. Migliorando il servizio, tutti i
   clienti hanno subito la versione nuova.
2. **Niente riferimenti VBA** a un altro database (R2): se il proprietario manca, il cliente compila e funziona lo stesso;
   il pulsante lo segnala con un messaggio (R5).
3. **Percorso relativo** dalla cartella del cliente (`..\..\<microprogetto>\MDB\...`): uguale a casa e in ufficio.
4. **Sola lettura**: il servizio legge il database del cliente ma non lo modifica. Per modificare si va nel proprietario.
5. **Un parametro solo**, semplice: il percorso del database del cliente (eventualmente `percorso|opzione`).
6. **Memoria**: sono due Access aperti insieme (in ufficio circa 150-250 MB in piu'): chiudere il servizio quando si e' finito.
7. Ogni servizio offerto e' nel **catalogo dei servizi** ([#01d](#01d-servizi-tra-microprogetti-come-si-offrono-e-come-si-usano))
   e descritto nel master plan del proprietario.

**Perche' non le alternative**: il riferimento VBA a un altro .mdb come libreria blocca la compilazione del cliente se il
file manca o si sposta (R2); una classe copiata nel cliente non puo' portarsi dietro una form, quindi si finirebbe per
copiare anche la form (R1).

### Lista di controllo prima di modificare un microprogetto

1. La modifica rispetta R1-R9? Se no: prima si decide qui l'eccezione o la nuova regola.
2. Chi usa gli oggetti che cambio? (inventario, catalogo TB99, clienti di TB12)
3. Copia di sicurezza del database (`MDB\BACKUP_CLAUDE_*`).
4. Modifica, poi compilazione e test.
5. Aggiorno il master plan del microprogetto e, se cambia una regola o lo stato, questo master plan (#10, #11, #12).

### R9 Operazioni collettive

Le operazioni che lavorano su piu' microprogetti insieme (pull, push, manifest, master plan, salvataggi) stanno in **un solo menu**,
`MSYS_GESTIONE_ATTIVITA.bat`, e sono descritte in [MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md): cosa fa ogni voce, dove scrive, cosa richiede.

- Un nuovo bat collettivo si aggiunge a MSYS_06 e al menu **nello stesso momento**; senza descrizione non si usa.
- Nessuna operazione collettiva forza git, sovrascrive o cancella archivi: pull solo `--ff-only`, push solo con `SI`, salvataggi solo aggiuntivi.
- All'ufficio solo lettura e pull (R7): niente push e niente salvataggi di sviluppo.

**Why:** a fine 2026 le operazioni collettive erano sparse tra radice MSYS e `STRUMENTI\` e non si sapeva cosa facessero senza leggere lo script.

## 01c Workflow: procedure e cartelle

### W1 Ciclo casa -> GitHub -> ufficio

```
  CASA (sviluppo)                                GITHUB                     UFFICIO (uso, 4 GB)
  1. git pull del microprogetto                  un repository              1. git pull (GitHub prevale)
  2. lista di controllo #01b                     per microprogetto          2. uso dei progetti
  3. backup MDB\BACKUP_CLAUDE_*                                             3. niente modifiche, niente commit
  4. modifica  ->  compilazione  ->  test
  5. COLLAUDO_MSYS.bat  (tutto OK?)
  6. aggiorno master plan (micro + generale #12)
  7. git_STATUS+PULL+ADD+COMMIT+PUSH.BAT   ---->  push  ---->
```

### W2 Modifica di un microprogetto

| Passo | Cosa | Dove |
|---|---|---|
| 1 | leggere le regole R1-R8 e il master plan del microprogetto | questo documento #01b; `<microprogetto>\MASTER_PLAN\` |
| 2 | chi usa gli oggetti che cambio? (altri microprogetti, catalogo TB99, clienti di TB12) | [MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md), [MSYS_01](MSYS_01_INVENTARIO.md) |
| 3 | copia di sicurezza del database + testo degli oggetti toccati | `<microprogetto>\MDB\BACKUP_CLAUDE_<data>_<motivo>\` |
| 4 | modifica nel database **proprietario** (R1) | `<microprogetto>\MDB\` |
| 5 | compilazione (Debug > Compila) e test | `<microprogetto>\MDB\Logs\` |
| 6 | trasferimento ai microprogetti che usano l'oggetto (R3) | TB30 |
| 7 | collaudo di tutto MSYS | `COLLAUDO_MSYS.bat` -> [MSYS_03](MSYS_03_COLLAUDO.md) |
| 8 | aggiornare il master plan del microprogetto e qui #10, #11, #12 | `.md` -> `GENERA_HTML.bat` / `GENERA_MASTER_PLAN.bat` |

### W3 Nuovo microprogetto

1. Decidere qui il codice e il compito (riga nella mappa #04) e il livello (#02).
2. Copiare la cartella modello `MSys_DF00` con il nuovo nome; rinominare `MSys_<COD>.mdb` e `GE_MSys_<COD>.mdb`.
3. Creare `MASTER_PLAN\MSys_<COD>_00_MASTER_PLAN.md` con il link al livello superiore (R6) e il pulsante MASTER PLAN.
4. Collegare le tabelle **solo dentro MSYS**; aggiungere i collegamenti in TB99 con la riga nel catalogo.
5. Creare il repository GitHub (`git_CREATE_GITHUB.BAT`), collaudo, aggiornamento #12.

### W4 Classi TB12 verso i macroprogetti clienti

TB12 (proprietario, test `TEST_TUTTI`) -> esportazione in `OBJECT\CLASSI\` -> **TB30** copia le classi nel cliente ->
controllo `VERSIONE` -> compilazione nel cliente. Solo classi, mai form o query (#01 "MSYS lavora da solo").

### W5 Cartelle delle procedure

| Cartella / file | Livello | A cosa serve |
|---|---|---|
| `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\MASTER_PLAN\` | 0 | master plan generale (`.md` sorgente, `.html` generato) |
| `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\STRUMENTI\` | 0 | `collaudo_msys.ps1`, `collegamenti_vecchi.ps1`, `struttura_msys.ps1`, `inventario_msys.ps1`, `genera_master_plan.py` |
| `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\DATI\` | 0 | risultati in json (inventario, collaudo) |
| `COLLAUDO_MSYS.bat`, `GENERA_MASTER_PLAN.bat` | 0 | lanciano gli strumenti (con Access chiuso) |
| `<microprogetto>\MASTER_PLAN\STRUMENTI\` | 2 | `GENERA_HTML.bat` + `md2html.py` del master plan del microprogetto |
| `<microprogetto>\MDB\BACKUP_CLAUDE_*` | 2 | copie di sicurezza prima di ogni modifica (escluse da git) |
| `<microprogetto>\git_*.BAT` | 2 | salvataggio su GitHub |

## 01d Servizi tra microprogetti: come si offrono e come si usano

Ogni microprogetto e' **proprietario** di qualcosa (dati, classi, form, funzioni) e **cliente** degli altri. Questa
sezione e' la guida unica: i master plan dei microprogetti la richiamano, non la ripetono.

### I tre modi per usare qualcosa di un altro microprogetto

| Cosa mi serve | Modo | Come | Regola |
|---|---|---|---|
| **i suoi dati** (una tabella) | **A - collegare** | tabella collegata al back-end del proprietario, **dentro MSYS**, con la riga nel catalogo TB99 | R3, #06 |
| **una funzione di base** (log, file, database, controlli) | **B - classe TB12** | le classi `MSys_TB12_Cls*` arrivano copiate da TB30; si usano con `Dim x As New MSys_TB12_Cls02_FILE` | R3, R4 |
| **una sua form o un suo lavoro completo** (navigare, importare, stampare...) | **C - servizio** | si apre il proprietario come programma separato con un parametro, in sola lettura | R8 |

Mai: copiare form, query o moduli di un altro microprogetto (R1); riferimento VBA a un altro .mdb (R2).

### Il cliente: come uso un servizio (modo C)

1. Cerco il servizio nel **catalogo** qui sotto (nome, proprietario, parametro).
2. Nella mia form metto un pulsante con il codice di R8 (percorso **relativo** al proprietario, controllo che esista, `Shell`
   con `/cmd <parametro>`). Oppure, quando ci sara', il metodo `ApriServizio` della classe TB12.
3. Il servizio si apre in una seconda finestra di Access; quando ho finito lo chiudo e torno al mio microprogetto.
4. Se il servizio deve **restituirmi un risultato**, lo scrive in un file di testo o in una tabella che il cliente
   ha collegato (es. `<cartella del cliente>\Logs\<servizio>_risultato.txt`): il servizio non modifica gli oggetti del cliente.
5. Nel mio master plan scrivo una riga "Usa il servizio X di Y" con il link alla voce del catalogo.

### Il proprietario: come offro un servizio

1. Il servizio e' una form (o una procedura) del proprietario che sa lavorare **su un database ricevuto come parametro**.
2. All'avvio il proprietario legge `Command()`: se e' vuoto si apre come sempre; se contiene un percorso apre il servizio
   su quel database, **in sola lettura** (DAO `OpenDatabase(percorso, False, True)`).
3. Controlla il parametro (R5): il file esiste? e' un database MSYS? Se no, messaggio chiaro e nessun errore VBA.
4. Scrive nel proprio log (`Cls01_LOG`) chi lo ha chiamato e con quale parametro.
5. Aggiunge una riga al **catalogo** qui sotto e descrive il servizio nel proprio master plan (sezione
   "Servizio offerto agli altri microprogetti (R8)").
6. Collaudo: il servizio si prova da almeno un cliente, a casa, prima del push.

### Catalogo dei servizi e di cio' che ogni proprietario mette a disposizione

| Proprietario | Cosa offre | Modo | Come si usa | Stato |
|---|---|---|---|---|
| **TB99** `MSys_TB99_LINK` | navigazione di un microprogetto: tabelle, query, form, moduli, collegamenti (form `Msys_TB99_LINK_FrmM02_GE_LINK`) | C | pulsante R8 con parametro = percorso del proprio database | da realizzare |
| **TB99** | i collegamenti a tutte le tabelle di tutti i microprogetti e il catalogo `Msys_TB99_LINK` | A | si collega da TB99 la tabella che serve | attivo |
| **TB12** `Msys_TB12_FILES` | classi LOG, FILE, DATABASE, OGGETTI, controlli prima dell'uso (`cls05`) | B | arrivano copiate da TB30; `New MSys_TB12_Cls..` | attivo (riordino in corso) |
| **TB30** `Msys_TB30_UTIL` | trasferimento di oggetti tra database (A -> B) | C | da trasformare in servizio con parametro (oggi si apre a mano) | in ricostruzione |
| **TB40** `MSys_TB40_PROG` | progetti e pagine della form master | A | tabelle collegate (`MSys_TB40_Tb01_PROGETTI`, `Tb02_PAGINE`) | attivo |
| **DF11** `MSys_DF11` | codici di progetto | A | tabelle collegate | attivo |
| **DF13** `MSys_DF13` | DLL del progetto | A | tabelle collegate | attivo |
| **ATTIVA_GEST** (livello 1) | form master che carica le sottoform di tutti i microprogetti | - | e' l'applicazione che usa gli altri; non offre servizi | attivo |

## 02 Struttura: cartella MASTER e microprogetti

### Livelli TOP DOWN (06/12/2026)

MSYS si legge e si costruisce **dall'alto verso il basso**. Ogni livello segue le regole di quello sopra.

| Livello | Cartella | Ruolo |
| --- | --- | --- |
| **0** | `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\` | **master plan generale**: le regole di programmazione valide per TUTTI i microprogetti (#01, #01b), la mappa, il piano, il collaudo. Non contiene database di lavoro. |
| **1** | `MSYS_ATTIVA_GEST\` | **applicazione MASTER**: la form master `AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER`, che gestisce tutti i microprogetti e carica le loro sottoform in automatico. Collega le tabelle dei microprogetti e ne usa gli oggetti. |
| **2** | `MSys_DFnn\`, `MSys_TBnn_<NOME>\`, `MSys_TREEVIEW\` | **microprogetti**: ognuno con una responsabilita' (#04), un back-end e un front-end; sono proprietari dei loro oggetti (R1). |

### Cartelle di servizio della cartella madre

Accanto ai livelli numerati la cartella madre `MSYS\` ha tre cartelle di servizio. Nessuna contiene microprogetti.

| Cartella | Cosa contiene | Come si attiva |
|---|---|---|
| `05_HASH\` | repository `MSYS_HASH`: manifest SHA-256 del codice puro e script del confronto (#14) | dal navigatore, voci `G` poi `F` (manifesti) e voce `M` (microprogetti) |
| `06_SALVATAGGI\` | archivi 7z per microprogetto e log, fuori da GitHub | dal navigatore, voce `S` (salvataggi) |
| `08_BAT\` | **tutti i bat e gli script di avvio della cartella madre**, tranne il navigatore (vedi sotto) | non si lancia direttamente: si usa il navigatore |

**Il navigatore.** Nella cartella madre c'e' un solo bat, **`MSYS_GESTIONE_ATTIVITA.bat`**. E' l'unico punto di ingresso per tutte le attivita' di MSYS: master plan (`M`), git collettivo (`G`), salvataggi (`S`), profili Windows Terminal (`R`) e istruzioni d'uso (`I`). Ogni voce apre un sottomenu, e `0` torna al livello sopra. I bat in `08_BAT` sono richiamati dal navigatore con percorso relativo alla cartella madre; i bat in `08_BAT` calcolano la radice con `%~dp0..`.

**Perche' cosi'.** La cartella madre resta leggibile: un bat per l'uso, tutti gli altri raggruppati per la manutenzione. Un bat nuovo va in `08_BAT`, con la voce nel navigatore e la descrizione in [MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md) nello stesso momento (R9).

**Nella cartella madre restano** il navigatore, il progetto Sublime (`Project_MSYS_*.sublime-*`) con il suo README (`REAME_MSYS_PROJECT.MD`) e le cartelle numerate.

```
  livello 0   00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT   regole generali (questo documento)
                         |
  livello 1   MSYS_ATTIVA_GEST                form master AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER
                         |                    (carica le sottoform dei microprogetti)
                         v
  livello 2   DF01 .. DF14   TB01 .. TB99   TREEVIEW      microprogetti
```

### La form master `AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER` (livello 1)

La form master gestisce tutti i microprogetti: ha 12 pagine e **carica in automatico** le sottoform del progetto scelto,
leggendo progetti e pagine **solo** da `MSys_TB40_PROG` (dal 06/12/2026), con il controllo preventivo delle form (R5).
**Dettaglio** (funzionamento, tabelle, sei passi di un oggetto, nomi): [master plan di livello 1](../../../01_FORM_MASTER/MSys_DEF_FORM_MASTER/OBJECT/MASTER_PLAN/Master%20Plan%20MSys.html).
Estensione ai clienti con la classe `MSys_TB12_Cls06_FORM_MASTER`: vedi #11.

### Cartelle

```
MSYS\                                  cartella principale MASTER
  00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT\       master plan, definizioni, inventario (questa cartella)
  MSys_DFnn\                           microprogetti di DEFINIZIONE
  MSys_TBnn_<NOME>\                    microprogetti di ARCHIVIO / SERVIZIO
  MSYS_ATTIVA_GEST\                    applicazione MASTER, livello 1 (form master di tutti i microprogetti)
```

Dentro ogni microprogetto:

```
<microprogetto>\
  MDB\         MSys_<COD>.mdb (back-end: solo tabelle)  +  GE_MSys_<COD>.mdb (front-end: oggetti)
  OBJECT\      oggetti esportati in testo (CLASSI, FORMS, TABLES, HTML con gli help)
  MASTER_PLAN\ piano del microprogetto (facoltativo)
  README_*.md  cosa fa il microprogetto
  git_*.BAT    salvataggio su GitHub (un repository per microprogetto)
```

## 02b Regole di programmazione e i 4 livelli di codice

> **Le regole di programmazione si trovano in `CLAUDE.md`** (radice MSYS). Sono visibili come pagina del menu: [REGOLE DI PROGRAMMAZIONE](MSYS_00_CLAUDE_REGOLE.html). Vanno lette prima di ogni modifica al codice, ai bat, agli script e al master plan.

Le regole complete stanno in [Regole di codifica](MSYS_00_REGOLE_CODIFICA.md). Qui il riassunto operativo, con gli esempi.

### Regole d'oro

1. **Ogni oggetto appartiene a un progetto e a un microprogetto**: il nome lo dice sempre.
2. **Un solo schema di nome**: `<PROGETTO>_<MICRO>_T<NN><TIPO>_<RUOLO><NN>_<NOME>`, massimo 64 caratteri.
3. **Il codice vive in testo** dentro `OBJECT\` (solo `.cls .bas .frm .md .bat .ps1`). `.mdb`, `LOGS\`, `BACKUP_*` e `.ldb` restano fuori dal versionamento e dall'hash.
4. **Ogni oggetto ha la Description**: nome esteso e attività. Il master plan del microprogetto si genera dal database, non si scrive a mano.
5. **Le dipendenze vanno in una sola direzione** (R2), i dati si collegano e il codice si trasferisce (R3).
6. **Solo a 64 bit**: ogni `Declare` ha `PtrSafe`, handle e puntatori sono `LongPtr`. Il collaudo non prova il 32 bit: il codice a 32 bit puro viene escluso e segnalato (dettaglio in [Regole di codifica](MSYS_00_REGOLE_CODIFICA.md), sezione 4b).

### I 4 livelli

| Livello | Che cosa è | Dove sta oggi | Esempio |
|---|---|---|---|
| **1 - Base** | regole, albero, master plan generale | `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT` (il `MSys_BASE_DEF_PROJECT` è in preparazione per le regole di costruzione) | `MSYS_00_REGOLE_CODIFICA.md` |
| **2 - Progetto** | cartelle di gruppo e di servizio | `01_FORM_MASTER`, `02_MODELLO_DF`, `03_ARCHIVI_TB`, `04_TREEVIEW`, `05_HASH`, `06_SALVATAGGI`, `08_BAT` (bat, attivati dal solo navigatore della cartella madre) | `02_MODELLO_DF\MSys_DF14` |
| **3 - Microprogetto** | cartella con database, codice e master plan | dentro il livello 2 | `MSys_DF14\MDB\MSys_DF14.mdb`, `MSys_DF14\OBJECT\MASTER_PLAN\` |
| **4 - Oggetti** | tabelle, query, form, report, moduli, classi | dentro il database del microprogetto | `Msys_DF14_Tbl01_DLL`, `Msys_DF14_Frm01_M01_GESTIONE_DLL` |

### Lettura di un nome (livello 4)

Esempio: `MSY_TB30_T01FRM_M01_LAVORI`

| Parte | Valore | Significato |
|---|---|---|
| `MSY` | progetto | progetto MSYS |
| `TB30` | microprogetto | archivio TB30 |
| `T01` | tabella di riferimento | tabella 1 del microprogetto |
| `FRM` | tipo | form |
| `M01` | ruolo e progressivo | master, numero 1 |
| `LAVORI` | nome | la form dei lavori |

Altri esempi dello stesso schema: `MSY_TB30_T01SEL_G01_MASTER` (query di selezione), `MSY_TB30_T01FRM_S01_ELENCO` (sottoform), `MSY_TB30_T01RPT_M01_STAMPA` (report master).

Per le tabelle: `Msys_<MICRO>_Tbl<NN>_<NOME>`, per esempio `Msys_DF14_Tbl01_DLL`.

> **Da adeguare**: `MSys_DF14` usa ancora i nomi del periodo precedente. Il riallineamento allo schema sopra (per esempio `MSY_DF14_T01FRM_S01_ELENCO`) va fatto quando si toccano quegli oggetti, con la tabella di corrispondenza.

---
## 03 Definizioni

| Termine | Significato |
|---|---|
| **Progetto MASTER** | tutto MSYS: la cartella principale che governa i microprogetti. Chiave di estrazione `MSys_*` |
| **Microprogetto** | una sottocartella con un codice (`DF11`, `TB40`), un compito, un back-end e un front-end. Chiave `MSys_<COD>_*` |
| **Definizione (DF)** | microprogetto con valori stabili che descrivono il sistema (comandi, tipi di oggetto, codici progetto, DLL...) |
| **Archivio (TB)** | microprogetto con dati che cambiano durante il lavoro; la copia di lavoro ha suffisso `_TMP` |
| **Back-end** | `MSys_<COD>.mdb`: solo tabelle, il file da proteggere |
| **Front-end** | `GE_MSys_<COD>.mdb`: collegamenti, query, form, report, moduli; si puo' ricostruire |
| **Applicazione MASTER** | `MSYS_ATTIVA_GEST_OGGETTI.mdb`: collega le tabelle di tutti i microprogetti e contiene gli oggetti importati |
| **Progetto specifico** | un progetto di un altro argomento (lavori pubblici, banca...) costruito con le regole MSYS |
| **Soggetto principale / terzo** | chi esegue un trasferimento: il microprogetto che opera su se stesso (principale) o che opera per conto di altri (terzo) |

## 04 Mappa dei microprogetti

Questa tabella e' la **fonte unica dei compiti**: la struttura navigabile delle cartelle
([MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md)) legge da qui l'attivita' di ogni cartella.

| Codice | Cartella | Compito | Stato |
|---|---|---|---|
| L0 | `00_PROGETTO_MASTER_PLAN\MSys_DEF_MSYS_PROJECT` | **livello 0 - master plan generale**: regole di programmazione di tutti i microprogetti, mappa, piano, collaudo, struttura | attivo |
| L1 | `MSYS_ATTIVA_GEST` | **livello 1 - applicazione MASTER**: form master `AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER` che carica le sottoform di tutti i microprogetti (progetti e pagine da TB40) | attivo |
| DF00 | `MSys_DF00` | **modello base** da copiare per un nuovo microprogetto | attivo |
| DF01 | `MSys_DF01` | **comandi e menu** | attivo |
| DF02 | `MSys_DF02` | **tipi di oggetto** (FORM, QUERY, TABELLE...) | attivo |
| DF03 | `MSys_DF03` | **quote** | da definire |
| DF04 | `MSys_DF04` | utile | da definire |
| DF05 | `MSys_DF05` | (nei vecchi README: attributi della tabella) | **da decidere**, vedi #11 |
| DF06 | `MSys_DF06` | **attributi della tabella** | senza database |
| DF10 | `MSys_DF10` | utile | da definire, senza database |
| DF11 | `MSys_DF11` | **codici di progetto** | attivo |
| DF12 | `MSys_DF12` | utile | da definire |
| DF13 | `MSys_DF13` | **DLL del progetto**: tabelle `Msys_DF13_DLL_PROGETTO`, `Msys_DF14_DLL_LIBRERIE`, `Msys_DLL_LIBRERIE`; moduli `MSys_DF13_Mdl01/Mdl04` | attivo |
| DF14 | `MSys_DF14` | utile | da definire, senza database |
| TB01 | `MSys_TB01_PROGETTI` | progetti, tipi oggetti (TB02) ed elenco oggetti (TB03) | attivo |
| TB06 | `MSys_TB06_MENU` | menu: voci (TB06), funzioni (TB07), oggetti (TB08) | attivo |
| TB12 | `Msys_TB12_FILES` | **base comune**: libreria di classi (LOG, FILE, DATABASE, OGGETTI, controlli prima dell'uso `cls05`) da trasferire ai clienti (R3, R4); moduli interni (test, help, duplicati); form GESTIONI, registro servizi, help | attivo |
| TB30 | `Msys_TB30_UTIL` | **utilita' di esportazione e importazione** degli oggetti tra progetti (A -> B), come soggetto principale o terzo | in ricostruzione |
| TB40 | `MSys_TB40_PROG` | **archivio dei progetti in lavorazione** (progetti e pagine): **unica** fonte di progetti e pagine della form master; le vecchie 401, 402, 501, 502 sono cancellate (06/12/2026) | attivo, rinominato il 22/11/2026 |
| TB99 | `MSys_TB99_LINK` | **tutti i collegamenti** di tutti i microprogetti da DF01 a TB40_PROG + TREEVIEW | attivo, da completare |
| — | `MSys_TREEVIEW` | treeview: ultimo microprogetto | attivo |

## 05 Trasferimento degli oggetti (esportazione e importazione)

**Regola (06/12/2026, R3):** il trasferimento del codice e' compito di **TB30**. Per TB12 si trasferiscono le classi.
Il modo 1 qui sotto (TB12 che si distribuisce da solo, copiando **tutti** gli oggetti `Msys_TB12*`) resta in uso finche'
TB30 non sa farlo, poi va tolto.

Ogni microprogetto, TB12 compreso, puo' essere trasferito in due modi:

1. **da TB12** (transitorio) (`SERVIZI_Distribuisci_pf`, pulsante DISTRIBUISCI): TB12 cancella nella destinazione ogni oggetto
   `Msys_TB12*` e lo ricopia, poi ricollega le tabelle TB12. Casi speciali nella tabella `Msys_TB12_FILES_OGGETTI`
   (AZIONE = ELIMINA / INSTALLA / COLLEGA / ESCLUDI).
2. **da TB30 UTIL**: motore generale di esportazione e importazione da un progetto A a un progetto B,
   - come **soggetto principale**: opera dentro TB30 e sposta oggetti tra due database esterni;
   - come **terzo**: le sue form/moduli vengono copiati per comodita' in altri microprogetti e operano li'.

Regole:

- Gli oggetti di importazione/esportazione stanno in **TB30** con prefisso `MSys_TB30_`: `MSys_TB30_Frm21_IMPORTA_OGGETTI`
  (importazione da un database esterno, usa le classi TB12 e il catalogo TB99 collegato), `MSys_TB30_Frm21_UTILITA_ALTRI_PROGETTI`,
  `MSys_TB30_Frm21_frmProgressBar`, `MSys_TB30_Frm22_IMPORTA_CANCELLA_Oggetti_Modello(_MSYS)`, `MSys_TB30_Frm99_SERVIZI_TUTTI`.
  Dal 22/11/2026 anche le utilita' per i progetti esterni: `MSys_TB30_Frm22_CANCELLA_IMPORTA_*` (CIVILIA, GEST_MENU, LLPP_ATTI,
  Tb03/Tb04), `MSys_TB30_Frm22_ATTIVA_TUTTO`, `MSys_TB30_Frm22_GESTIONE_Oggetti_MSYS_new`, `MSys_TB30_Frm25_ESPORTA_*`.
- TB30 collega da TB99 le tabelle del catalogo `Msys_TB99_LINK` e `Msys_TB99_LINK_Object` (i dati restano in TB99).
- Negli altri progetti non ci sono piu' copie `UTILITA_Msys_*` di form e query (fase 3b); il codice progetto `UTILITA_Msys` nei dati di TB01/TB02/TB03/DF03 resta finche' non si sistema DF11.
- **TB99 non esporta e non importa oggetti**: usa la sua posizione solo per creare e ricostruire i collegamenti.
- Prima di ogni trasferimento: copia di sicurezza del database di destinazione.

## 06 Collegamenti (TB99_LINK)

- TB99 contiene i collegamenti alle tabelle di **tutti** i microprogetti, da DF01 a TB40_PROG, piu' TREEVIEW.
- Il catalogo `Msys_TB99_LINK` registra per ogni tabella collegata: nome, database (`Database_s`), codice del
  microprogetto (`COD_SUB_PROGETTO_s` = codice breve, es. `MSys_TB40`, `MSys_TB06`, `MSys_TREEVIEW`).
- Ogni collegamento di TB99 deve avere la sua riga nel catalogo (controllo: nessun collegamento senza riga).
- Non si collegano le tabelle `Errori di incollamento` (tabelle di errore create da Access) ne' il modello DF00.
- La copertura attuale e i buchi (es. TREEVIEW non collegato) sono nell'[inventario](MSYS_01_INVENTARIO.md).
- **I collegamenti vanno solo dentro MSYS** (in ufficio esiste solo la cartella MSYS): quelli fuori sono in [MSYS_04](MSYS_04_COLLEGAMENTI_FUORI_MSYS.md);
  la mappa "chi prende tabelle da chi" e' in [MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md#2-collegamenti-tra-microprogetti).
- **TB99 come visore centrale** (proposta del 06/12/2026, condivisa): la form `Msys_TB99_LINK_FrmM02_GE_LINK` oggi naviga i
  collegamenti del progetto corrente. Va estesa per **navigare anche dentro gli altri microprogetti** (TB01, TB02, ...):
  scelto un microprogetto, apre in **sola lettura** i suoi database (DAO) e mostra tabelle, query, form, moduli e collegamenti.
  Cosi' la form **non si esporta** negli altri microprogetti (niente copie, niente confusione, R1) e da un solo punto si ha il
  quadro di ogni microprogetto. Non modifica niente negli altri database: per modificare si va nel proprietario.

## 07 Nomi e chiavi di estrazione (sintesi)

La grammatica completa e' nel master plan di `MSYS_ATTIVA_GEST`. Le regole principali:

- Prefisso sempre `MSys_` + codice del microprogetto di **4 caratteri** (`DF01`, `TB40`) + tipo e numeri + ruolo + descrizione:
  `MSys_DF01_Qry01_01_SEL_COMANDI_TUTTI`.
- La **cartella** e i **database** possono avere un nome descrittivo dopo il codice (`MSys_TB40_PROG`, `Msys_TB12_FILES`,
  `Msys_TB30_UTIL`); gli **oggetti** restano con la chiave a 4 caratteri (`MSys_TB40_Tb01_PROGETTI`), cosi' il filtro
  `MSys_TB40_*` continua a funzionare.
- Tipi: `Tb` tabella, `Qry` query, `Frm..._M` form principale, `Frm..._S` sottoform, `Rpt` report, `Mdl` modulo, `Cls` classe, `Mcr` macro.
- Ruoli delle query: `SEL INS UPD DEL GRP UNI XTB MAK`. Suffisso `_TMP` per i temporanei.
- Niente date o `_OLD` nei nomi degli oggetti in uso: le versioni stanno in git, le copie `*_OLD_*` sono escluse da git.
- **Office a 64 bit**: ogni `Declare` verso le API di Windows deve avere `PtrSafe`, e handle/puntatori (hWnd, hFile, VarPtr...)
  devono essere `LongPtr`, anche nelle variabili che li contengono. Un solo `Declare` vecchio blocca la compilazione di TUTTO il database.

## 08 Salvataggi

- Un repository git per ogni microprogetto. Le operazioni collettive sono nel navigatore `MSYS_GESTIONE_ATTIVITA.bat` (dettaglio in [MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md)): PULL e PUSH per tutti i repository, con PUSH che chiede `SI`.
- `git_STATUS+PULL+ADD+COMMIT+PUSH.BAT`: il log si scrive in `%TEMP%` e solo alla fine in `git_LOG.txt` (escluso da git).
- Salvataggi 7z collettivi (voce 6 del menu): un archivio per microprogetto in `06_SALVATAGGI\<sigla>_SALVATAGGI\`, con data e log in `06_SALVATAGGI\SALVATAGGI_LOG.txt`. Richiedono Access chiuso. Non vanno su GitHub (`06_SALVATAGGI` non è un repository).
- Copie di sicurezza locali (escluse da git): `MDB\BACKUP_CLAUDE_*`, `MDB\BACKUP_TB12_DISTRIBUISCI_*`, `AA_SALVATAGGI\`, `AA_BACKUP_GITHUB\`.
- **I file .mdb sono binari**: se due PC li modificano, git non li unisce; si sceglie una versione (`git checkout --ours/--theirs`).

## 09 Progetti specifici di altri argomenti

Un progetto di un altro argomento (es. lavori pubblici, banca) e' una **nuova cartella MASTER** con la stessa struttura:

```
<ARGOMENTO>\                       es. LLPP\  oppure  BANCA\
  <ARG>_AA_PROJECT_E_MASTER_PLAN\  il suo master plan
  <ARG>_DFnn\  <ARG>_TBnn_<NOME>\  i suoi microprogetti
```

- Riceve da MSYS la base comune (TB12) e l'utilita' di trasferimento (TB30).
- Le sue definizioni (DF) e i suoi archivi (TB) sono propri; le tabelle dei progetti specifici si attivano dopo le definizioni.
- Nell'inventario risultano ancora collegamenti a vecchi archivi di lavori pubblici (`y:\LAVORI_PUBBLICI...`): da rivedere quando si crea il master dei lavori pubblici.

## 10 Piano di lavoro

| Fase | Cosa | Stato |
|---|---|---|
| 1 | Master plan, definizioni, inventario automatico | **fatto** (22/11/2026), da integrare |
| 2 | TB40 -> `MSys_TB40_PROG` (cartella e database), ricollegati GE_TB40, ATTIVA_GEST, TB99 | **fatto** (22/11/2026) |
| 3 | Oggetti di importazione/esportazione da TB99 a TB30, rinominati `MSys_TB30_*`; tolti i doppioni da TB99 | **fatto per TB30 e TB99** (22/11/2026) |
| 3b | Copie `UTILITA_Msys_*` negli altri progetti: vecchie Frm21 e query Qry21 tolte (11 database); Frm22/Frm25 portate in TB30 come `MSys_TB30_*` | **fatto** (22/11/2026); restano i moduli DLL `UTILITA_*` di DF13 e TREEVIEW (vanno in DF13) |
| 4 | TB99 completo: collegamenti di tutti i microprogetti DF01..TB40_PROG + TREEVIEW | **fatto** (22/11/2026): 72 collegamenti, tutti nel catalogo; da valutare le tabelle locali dei front-end `GE_` |
| 5 | Pulizia dei collegamenti rotti (vecchi percorsi `MSYS_OGGETTI\`, `y:\LAVORI_PUBBLICI...`) | **fatto** (22/11/2026): 5 ricollegati, 18 tolti (elenco in [MSYS_02_COLLEGAMENTI_TOLTI](MSYS_02_COLLEGAMENTI_TOLTI.md)) |
| 6 | Nomi degli oggetti secondo la grammatica (#07), un microprogetto alla volta | da fare |
| 7 | Definizioni mancanti (DF03, DF04, DF06, DF10, DF12, DF14) e tabelle dei progetti specifici | da fare |
| 8 | Regole generali R1-R8 (#01b) | **scritte** (06/12/2026); R8 servizi tra microprogetti: regola scritta, servizio TB99 da realizzare |
| 8a | TB12 secondo R4: log tramite `Cls01_LOG`, `VERSIONE`, niente `MsgBox`, `cls05` per i controlli prima dell'uso (dettaglio nel master plan di TB12) | in corso |
| 8b | TB30 trasferisce le classi TB12 ai clienti e controlla `VERSIONE`; si toglie `SERVIZI_Distribuisci_pf` | da fare |
| 8c | R6 negli altri microprogetti: `MASTER_PLAN\<COD>_00_MASTER_PLAN.md` e pulsante MASTER PLAN | da fare (fatto in TB12) |

### Piano GitHub: aggiornare, non ricostruire (stato al 08/12/2026)

**Stato letto in locale** (senza scaricare da GitHub): quasi tutti i repository hanno file **non tracciati** (master plan, bat, manifest, progetti Sublime); `Msys_TB12_FILES` ha **2 commit non pushati**; `Msys_TB30_UTIL` e' sul branch `calcolo`. I database `.mdb` non tracciati **non vanno mai su GitHub** (regola R7 e #08): il commit collettivo li esclude.

**Conclusione:** si **aggiorna** GitHub con commit e push. La ricostruzione da GitHub serve solo come **prova** una volta, in una cartella di prova fuori da MSYS, senza sovrascrivere nulla.

Passi, in ordine. Ogni passo si spunta qui quando e' fatto.

| # | Passo | Dove si fa | Esito atteso |
|---|---|---|---|
| 1 | **Stato da GitHub**: STATO con fetch, per vedere divergenze e commit da scaricare | navigatore `G` poi `T` | nessun repository "divergente" |
| 2 | **Scaricare le novita' dall'altra sede** prima di committare, se ce ne sono | navigatore `G` poi `P` (pull, mai forzato) | pull riusciti; quelli non riusciti si risolvono a mano |
| 3 | **Controllo dei file non tracciati**: verificare che siano quelli voluti; decidere per i dubbi (`Project_*.sublime-workspace`: di norma fuori; `MASTER_PLAN\*.html`: generati, si possono committare) | git status per repository | lista approvata |
| 4 | **Collaudo** di tutti i database, Access chiuso (prima del push, #13) | navigatore `M` poi `C` | **fatto 08/12/2026 18:44**: 36 database su 36 senza problemi |
| 5 | **Manifest CASA aggiornato** (codice puro e manifest in `05_HASH`) | navigatore `G` poi `F`, luogo CASA | manifest generato, 112/113 file |
| 6 | **Commit collettivo**, un messaggio per tutti, solo locale | navigatore `G` poi `C` (chiede messaggio e `SI`) | commit per repository con modifiche; nessun `.mdb` nel commit |
| 7 | **Push collettivo** dei soli repository con commit pendenti e non divergenti | navigatore `G` poi `U` (chiede `SI`) | `TB12` incluso (2 commit); `TB30` verificato sul branch `calcolo` |
| 8 | **Verifica finale**: STATO con fetch, nessun commit avanti | navigatore `G` poi `T` | tutti i repository allineati |
| 9 | **Ufficio**: pull, manifest UFFICIO, confronto con il manifest CASA | navigatore `G` poi `P`, poi `G` poi `F` (UFFICIO) | `CONFRONTO_UFFICIO.html`: IDENTICI, oppure differenze da capire |
| 10 | **Prova di ricostruzione** (una volta): clone di `MSYS_HASH` e di `MSys_DEF_MSYS_PROJECT` in una cartella di prova fuori da MSYS | comandi git a mano, cartella di prova | i file del passo 6 sono presenti nel clone |
| 11 | **Registrare l'esito** in #12 Aggiornamenti, con data e numeri | questo documento | voce datata |

**Attenzione.** Non forzare mai push o pull: una divergenza si risolve a mano. Non committare `.mdb`, `LOGS`, `BACKUP_*`, `AA_SALVATAGGI`, `06_SALVATAGGI`. Se il passo 3 trova file inattesi, si fermano i passi 6 e 7 finche' non sono decisi.

Ogni fase: inventario -> controllo di chi usa gli oggetti -> copia di sicurezza -> modifica -> verifica -> aggiornamento di questo piano.

## 11 Decisioni aperte

- **DF05 o DF06 per gli attributi della tabella?** DF05 ha i database, DF06 no; la definizione dice DF06.
- **Due registri di progetti e pagine**: TB40_PROG (progetti + pagine della Form MASTER) e TB12 (`Msys_TB12_FILES_PROGETTI` + `Msys_TB12_FILES` per la form unica GESTIONI) fanno cose simili. Va deciso se TB12 usera' TB40_PROG o se restano separati.
  Collegato alla decisione seguente: lo stesso meccanismo (progetti + pagine + caricamento automatico) e' gia' in due posti.
- **27 collegamenti di ATTIVA_GEST alla vecchia cartella** (06/12/2026) senza un database uguale in MSYS: vecchio menu
  `MSYS_MENU\MENU_TB01/02/03` (9: sostituito da `MSys_TB06_MENU`?), `MSys_DF10` (3) e `MSys_DF14` (3) (cartelle MSYS senza
  database), inventari per tipo `MSys_FORMS`, `MSys_QUERY`, `MSys_TABELLE`, `MSys_MODULI`, `MSys_REPORT` (12: da unire in TB03
  secondo il master plan di livello 1). Per ognuno: portare il database in MSYS, oppure togliere il collegamento se non serve.
- **Form master per i clienti** (06/12/2026): estendere il caricamento automatico delle sottoform della form master
  (livello 1, vedi #02) ai clienti lavori pubblici di Frosinone. Proposta: un'unica classe TB12 che fa il caricamento,
  usata dalla form master di MSYS, dalla form GESTIONI di TB12 e dalle form master dei clienti. Da considerare dopo il
  collaudo di MSYS.
- **Codice progetto `UTILITA_Msys`** nei dati (TB01 progetti, TB02, TB03 elenco oggetti con 31 nomi vecchi, DF03 quote): da allineare a TB30 quando si sistemano i codici progetto (DF11).
- **Tabelle DLL in DF13** con nomi vecchi (`Msys_DF14_DLL_LIBRERIE`, `Msys_DLL_LIBRERIE`): rinominarle `MSys_DF13_...` insieme alle query e ai moduli di TREEVIEW che le usano. Nel back-end `MSys_DF13.mdb` ci sono anche moduli (il back-end dovrebbe avere solo tabelle).
- **`CLASSE_GESTIONE_OGGETTI_DATABASE`** esiste in 11 progetti in versioni diverse (in GE_TB06 la vecchia impediva la compilazione): tenere come riferimento quella di TB30.
- **Nomi dei microprogetti TB01 e TB06**: contengono piu' back-end (TB02, TB03, TB07, TB08) in una sola cartella.
- **`CLASSE_GESTIONE_OGGETTI_FORM**(PRENDERE QUELLA DI CASA)`** in TB99: non la usa piu' nessuno (la usava solo la vecchia form di importazione); spostarla in TB30 o eliminarla?
- **Prefisso dei moduli TB12**: `MSys_TB12_Cls*` per le classi e `Msys_TB12_FILES_Frm*` per le form (due forme diverse).
- ~~Form GESTIONI e R3~~ → **deciso il 06/12/2026**: la form GESTIONI resta interna a MSYS (condivisa tra i microprogetti
  MSYS); ai macroprogetti clienti vanno solo le classi TB12.
- ~~Codice TB01~~ → **chiarito il 06/12/2026**: in MSYS `TB01` e' `MSys_TB01_PROGETTI`. I clienti lavori pubblici
  (`TB01_LLPP`, `TB02_LLPP`, ...) sono di un altro macroprogetto, in ufficio, e non stanno in MSYS.
- **Oggetti LLPP ancora usati da form MSYS** (06/12/2026): `CLASSE_ATTI_Tb01_Gestione` e' usata solo per aprire un file
  o una cartella (`APRO_PATH_O_FILE_GENERICI_pSub`) dalle form `Msys_DF02_Frm01_01_TIPO_OGGETTI` (in GE_DF00..04 e nei back-end
  DF00..04), `Msys_DF01_Frm01_M01_GE_COMANDI`, `Msys_DF11_Frm01_M01_GE_CODICE_PROGETTI_TUTTI`, `PROGETTI_Msys_TB01Frm01_01_PROJECT`;
  `LLPP_CLASSE_MENU_LAVORI_PUBBLICI` dal menu di TREEVIEW e `LLPP_ATTI_Tb01_Gestione_Classe` da `PROGETTI_GESTIONE_TUTTI_Classe` di TREEVIEW (tolta e rimessa il 06/12/2026: senza, TREEVIEW non compila); le 4 form LLPP di TB30 da `MSys_TB30_Frm22_ATTIVA_TUTTO` e
  `Frm25_ESPORTA_Modello_MSYS`. Da sostituire con `MSys_TB12_Cls02_FILE.ApriFile` e togliere i rami LLPP, poi cancellare.
- **Nome `MSys_TB12_cls05_GestioneOggettiAccess`**: `cls` minuscolo e descrizione lunga, diversa dalle altre classi
  (`Cls04_OGGETTI`). Tenuto cosi' per scelta; eventuale nome uniforme `MSys_TB12_Cls05_CONTROLLI`.
- **Oggetti `*_OLD_2026_11_22`** ancora dentro `Msys_TB12_FILES.mdb` (2 form): #07 dice niente `_OLD` negli oggetti in uso; toglierli?

## 12 Aggiornamenti per anno e data

Il piu' recente e' in alto. L'ultimo aggiornamento e' riportato anche in testa al documento.

### 2026

| Data | Modifica |
|---|---|
| 08/12/2026 | **Collaudo MSYS: 36 database su 36 senza problemi** (`M` poi `C`, navigatore). Correzioni fatte in giornata: percorso di ricerca dei database (ora la cartella MSYS), macro `AutoExec` disattivata sulla copia di TB99 (tipo oggetto `4` al posto di `-4`), classe `CLASSE_ATTI_Tb01_Gestione` rimossa da DF11 con copia di sicurezza, nuovo `STRUMENTI\collaudo_completo.ps1` che registra collaudo, struttura e pagine html in `08_BAT\LOG_COLLAUDO_<data-ora>.txt`. Rigenerati i master plan di DF12, DF13 e DF14; restano 15 microprogetti senza master plan o database. Salvataggi completi di 23 progetti (`S` `T`, 0 errori, log `08_BAT\LOG_SALVATAGGI_<data-ora>.txt`) |
| 08/12/2026 | **Operazioni collettive** in pagina propria [MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md), con voce di menu separata: descritte le 6 voci di `MSYS_COLLETTIVI.bat` (STATO, PULL, PUSH, MANIFESTI, MASTER PLAN, SALVATAGGI), i file che le richiamano e la sequenza casa/ufficio. Nuova regola R9 (#01b) e sezione 08 aggiornata (salvataggi in `06_SALVATAGGI`, non piu' `AA_SALVATAGGI`). Stato: ultimo salvataggio collettivo solo DF14 (08/12 13:07); salvataggio completo ancora da fare |
| 06/12/2026 | **R8 Servizi tra microprogetti** (#01b): un microprogetto usa il servizio di un altro aprendolo con un parametro, senza copiarne le form (es. DF13 -> navigazione TB99). Blocco dei richiami uguale in tutti i microprogetti (`STRUMENTI\richiami_msys.py`): link al livello superiore + promemoria R8 con link alla spiegazione, nei master plan di ATTIVA_GEST, TB01, TB06, TB12, TB99 e nelle 15 schede generate |
| 06/12/2026 | ATTIVA_GEST (livello 1): 10 collegamenti riportati dentro MSYS (DF01, DF11, DF13) con `STRUMENTI\ricollega_in_msys.ps1`; compila. Restano 27 collegamenti a database che esistono solo nella vecchia cartella (vedi #11). Backup `MDB\BACKUP_CLAUDE_2026_12_06_14_30_48_RICOLLEGA_IN_MSYS` |
| 06/12/2026 | Livelli TOP DOWN (#02: L0 master plan generale, L1 `MSYS_ATTIVA_GEST` con la form master `AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER`, L2 microprogetti); workflow delle procedure e delle cartelle (#01c); struttura navigabile delle cartelle e collegamenti tra microprogetti ([MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md), `STRUMENTI\struttura_msys.ps1`); link di ritorno al livello superiore nei master plan di ATTIVA_GEST, TB01, TB06, TB12, TB99; TB99 come visore centrale (#06) |
| 06/12/2026 | Form master solo su `MSys_TB40_PROG` (12 progetti, 57 pagine): tolti 401/402/501/502 - in ATTIVA_GEST 12 tabelle (collegate e locali `MSys_TAB40_*`, `MSys_TAB501_*`, `MSys_TB0502_*`), 12 query, 7 form; in TB01 e GE_TB01 i collegamenti `MSys_TB0502_*`, le query e le form `MSys_TAB502_*`; in GE_TB01 nascosta la pagina 11 di `PROGETTI_Msys_TB01Frm00_GE_PROGETTI`. Tutti compilano. Backup `MDB\BACKUP_CLAUDE_2026_12_06_14_26_31_TOGLI_401_402_501_502` |
| 06/12/2026 | Regole generali R1-R7 e lista di controllo (#01b). TB12: moduli `Mdl97_CONTROLLO_DUPLICATI_CLASSI` e `Mdl98_REIMPORTA_UNO` in TB12, unico nome nuovo `MSys_TB12_cls05_GestioneOggettiAccess`; corretto `Mdl00_..._TEST` che non compilava; pulsante MASTER PLAN nella form GESTIONI |
| 06/12/2026 | Regola "MSYS lavora da solo: ai clienti solo le classi TB12". Collaudo di tutti i database (`COLLAUDO_MSYS.bat`, MSYS_03): 34 su 35 compilano (non compila `MSys_DF11.mdb`). Elenco dei 192 collegamenti che puntano alla vecchia cartella `MSYS_OGGETTI` (MSYS_04). Tolti da MSYS gli oggetti LLPP non usati: separatore `CLASSE_ATTI_}...` (DF00, DF02, DF03, DF04), `CLASSE_ATTI_TB01_GESTIONE` (TB02, TB03, TREEVIEW), macro `CERCA_TABELLA_McrTb01_ATTI_DI_IMPEGNO` (TB06, TB07, TB08) e `COLLEGA_Mcr_LLPP_IMPEGNI_Tb02_ELENCO_DI_SPESA` (TB07, TB08), form `fileDialog` (TB12); backup in `MDB\BACKUP_CLAUDE_*_TOGLI_LLPP` di ogni microprogetto, con il testo degli oggetti tolti |
| 22/11/2026 | Creato il master plan (v0.1) e l'inventario automatico |
| 22/11/2026 | TB40 rinominato `MSys_TB40_PROG` (cartella e database); ricollegati GE_TB40_PROG, ATTIVA_GEST, TB99; catalogo TB99 aggiornato (`COD_SUB_PROGETTO_s` da `MSys_TB40N` a `MSys_TB40`) |
| 22/11/2026 | TB12: distribuzione v1.3 (cancella e ricopia tutti gli oggetti TB12, ricollega le tabelle); form GESTIONI con pagine numerate e layout adattabile |
| 22/11/2026 | Fase 3: in TB30 la nuova form di importazione (da TB99, versione del 19/11) e le altre utilita' rinominate `MSys_TB30_*`, tolte le vecchie `UTILITA_Msys_*`; TB30 riceve le classi TB12 (DISTRIBUISCI) e collega il catalogo TB99. In TB99 tolte le 8 form `UTILITA_Msys_*` e la pagina IMPORTA OGGETTI di `Msys_TB99_LINK_FrmM02_GE_LINK`: TB99 fa solo i collegamenti |
| 22/11/2026 | Fase 4: TB99 collega anche TREEVIEW (5 tabelle), TB02_TIPO_OGGETTI (7) e TB03_ELENCO_ObjProgetti (4), con le righe nel catalogo; aggiunte le righe mancanti di `Msys_TB12_FILES_OGGETTI` e `_PROGETTI`; totale 72 collegamenti |
| 22/11/2026 | Fase 3b: tolte le vecchie copie `UTILITA_Msys_Frm21/22/25` (35 form) e `UTILITA_Msys_Qry21_*` (150 query) da 11 database; 13 utilita' Frm22/Frm25 portate in TB30 come `MSys_TB30_*`; dal catalogo TB99 tolti 5 oggetti e 18 destinazioni delle form cancellate. Tutti i database compilano come prima |
| 22/11/2026 | Fase 5: collegamenti rotti puliti (5 ricollegati a DF02/DF13, 18 tolti, elenco in MSYS_02); GE_TB06 ora compila (classe `CLASSE_GESTIONE_OGGETTI_DATABASE` sostituita con quella di TB30); DLL in DF13: importate `Msys_DF14_DLL_LIBRERIE` (5 righe, dal vecchio MSys_DF14) e `Msys_DLL_LIBRERIE` (7 righe, dal vecchio MSYS_N01_OGGETTI), moduli `UTILITA_MsysDF13*` -> `MSys_DF13_*`, in TREEVIEW `UTILITA_Msys_*` -> `MSys_DF13_*`; GE_DF13 e TB99 collegano le nuove tabelle |
| 22/11/2026 | TREEVIEW ora compila: la causa era il codice a 32 bit (14 `Declare` senza `PtrSafe` in `clsFile` e `API_WINDOWS_Test_Excel`), aggiornati a 64 bit con `LongPtr` per handle e puntatori |

## 13 Collaudo e strumenti di controllo

| Strumento | Cosa fa | Risultato |
|---|---|---|
| `COLLAUDO_MSYS.bat` (`STRUMENTI\collaudo_msys.ps1`) | su COPIE in %TEMP%: compilazione, riferimenti VBA mancanti, `Declare` senza `PtrSafe`, collegamenti rotti, dimensione prima e dopo la compattazione | [MSYS_03_COLLAUDO](MSYS_03_COLLAUDO.md) |
| `STRUMENTI\collaudo_completo.ps1` (lanciato da `COLLAUDO_MSYS.bat`) | procedura completa: collaudo dei database, struttura, pagine html; trascrizione in `08_BAT\LOG_COLLAUDO_<data-ora>.txt`, aperta a fine lavoro con il giudizio | il log |
| `STRUMENTI\collegamenti_vecchi.ps1` | sola lettura: collegamenti che puntano fuori da MSYS e se la stessa tabella (locale) esiste dentro MSYS | [MSYS_04_COLLEGAMENTI_FUORI_MSYS](MSYS_04_COLLEGAMENTI_FUORI_MSYS.md) |
| `STRUMENTI\ricollega_in_msys.ps1 -Database <file> [-Applica]` | riporta dentro MSYS i collegamenti che puntano fuori, solo se la stessa tabella locale con le stesse righe esiste in MSYS; senza `-Applica` e' solo una prova; con `-Applica` fa prima il backup | elenco a video |
| `STRUMENTI\richiami_msys.py` | scrive il blocco dei richiami (link al livello superiore + promemoria delle regole, es. R8) in tutti i master plan dei microprogetti; per un nuovo promemoria si aggiunge una riga in `PROMEMORIA` | i master plan dei microprogetti |
| `STRUMENTI\struttura_msys.ps1` | sola lettura: struttura navigabile delle cartelle (attivita' da #04, master plan, database) e collegamenti tra microprogetti | [MSYS_05_STRUTTURA_E_COLLEGAMENTI](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md) |
| `MSYS_GESTIONE_ATTIVITA.bat` (radice MSYS) | navigatore delle operazioni collettive: STATO, PULL, PUSH, MANIFESTI, MASTER PLAN, SALVATAGGI; descrizione completa in [MSYS_06](MSYS_06_OPERAZIONI_COLLETTIVE.md) | a video e `06_SALVATAGGI\SALVATAGGI_LOG.txt` |
| `GENERA_MASTER_PLAN.bat` | inventario dei database e pagine html | [MSYS_01_INVENTARIO](MSYS_01_INVENTARIO.md) |

**MSYS e' collaudato** quando: tutti i database compilano, nessun collegamento e' rotto o punta fuori da MSYS, nessun
`Declare` senza `PtrSafe`, nessun riferimento VBA mancante, nessun oggetto dei macroprogetti clienti dentro MSYS.
Il collaudo si lancia con Access chiuso, prima di ogni push verso GitHub: navigatore `M` poi `C`.

**Solo a 64 bit.** Il collaudo non modifica il codice: apre copie dei database e le compila con Access a 64 bit. Il ramo `#If VBA7` / `#Win64` e' quello compilato, il ramo `#Else` (32 bit) no. I database con codice a 32 bit puro (`Declare` senza `PtrSafe` fuori dai blocchi `#If`) vengono **esclusi** dalla compilazione e segnalati in una riga a parte di [MSYS_03_COLLAUDO](MSYS_03_COLLAUDO.md): non risultano ne' OK ne' errore.

**Stato al 08/12/2026 (18:44): MSYS e' collaudato.** 36 database su 36 senza problemi, compresi DF11 e TB99. Spazio 130.668 KB, 106.920 KB dopo la compattazione. Rapporto dettagliato in [MSYS_03_COLLAUDO](MSYS_03_COLLAUDO.md). Log: `08_BAT\LOG_COLLAUDO_2026-12-08_184237.txt`.

**Due casi particolari del collaudo:**
- **TB99** ha la macro `AutoExec`, che Access blocca nella cartella temporanea. Il collaudo apre la copia, rinomina `AutoExec` in `AutoExec_COLLAUDO_OFF` e poi compila: il file vero non viene toccato.
- **DF11**: la compilazione dava errore per la classe `CLASSE_ATTI_Tb01_Gestione`, mancante. Il riferimento è stato tolto dal form `Form_Msys_DF11_Frm01_M01_GE_CODICE_PROGETTI_TUTTI` (righe di creazione, chiamata e rilascio), con copia di sicurezza in `02_MODELLO_DF\MSys_DF11\MDB\BACKUP_CLAUDE_2026_12_08_PRE_CLASSE_TB01\`.

Il collaudo gira nella procedura completa `STRUMENTI\collaudo_completo.ps1`, lanciata da `COLLAUDO_MSYS.bat`: collaudo, struttura e pagine html, con un solo log in `08_BAT`.

---

## 14 Confronto hash tra ufficio e casa

Il confronto verifica che il **codice puro** (`OBJECT\`) sia identico nelle due sedi. Il manifest è un elenco: un hash SHA-256 per ogni file, più un hash totale.

**Stato al 08/12/2026**

| Sede | Manifest | File | Totale |
|---|---|---|---|
| Ufficio | generato | 113 | `114156cef6e94aec03217c8c97c17302181e2db86bd4963108bce169c3463588` |
| Casa | da generare | - | - |

**Come leggere il risultato** (il menu a sinistra, voce "Confronto hash", porta alle pagine):

- **IDENTICI**: stesso totale, nessuna differenza. Le due sedi hanno lo stesso codice puro.
- **DIVERSI**: la pagina elenca i file con hash diverso o presenti in una sola sede.
- **ERRORE**: uno dei manifest manca o non si legge. Lo script si ferma con codice 2 e scrive il motivo a video; non viene generata nessuna pagina di confronto.

**Dove sta.** La cartella `05_HASH` (livello 2) è il repository GitHub `MSYS_HASH`: il manifest è il ponte tra le due sedi, e passa da GitHub come ogni altro repository. Lo script è `05_HASH\GENERA_MANIFEST_HASH.ps1`.

**File che produce** (tutti in `05_HASH`):

| File | Cosa è |
|---|---|
| `HASH_GIACOMO_UFFICIO.txt` / `.html` | manifest della sede ufficio (testo per il confronto, vista per la lettura) |
| `HASH_GIACOMO_CASA.txt` / `.html` | manifest della sede casa |
| `CONFRONTO_CASA.html` / `CONFRONTO_UFFICIO.html` | esito dell'ultimo confronto, letto dal menu |

**Flusso completo** (il navigatore `MSYS_GESTIONE_ATTIVITA.bat`, voci `G` e `M`):

1. **Casa**: `G` poi `F` (manifesti), luogo CASA. Il manifest va committato nel repository `MSYS_HASH` (la voce `G` poi `C`, commit, con messaggio) e poi inviato su GitHub (`G` poi `U`, push).
2. **Ufficio**: `G` poi `P` (pull) per scaricare il manifest da GitHub, poi `G` poi `F` (manifesti), luogo UFFICIO.
3. **Confronto**: lanciato dalla sede che vuole il risultato, con il manifest dell'altra sede. Lo script rigenera sempre il manifest locale prima di confrontare, così un file vecchio non dà un esito falso.

Comando diretto (dalla cartella `05_HASH`, con il manifest dell'altra sede nella stessa cartella):

`GENERA_MANIFEST_HASH.ps1 -Luogo CASA -Confronta .\HASH_GIACOMO_UFFICIO.txt`

Il risultato va in `CONFRONTO_CASA.html`, che il menu troverà automaticamente.

**Non più in uso.** `CONFRONTA_HASH.ps1` leggeva i log `git_HASH_PULL_*` e `git_HASH_PUSH_*` del vecchio salvataggio `DOS_ATTIVA_TUTTI_GIT.bat`, eliminato l'08/12/2026. Non va usato: il confronto è `GENERA_MANIFEST_HASH.ps1 -Confronta`.