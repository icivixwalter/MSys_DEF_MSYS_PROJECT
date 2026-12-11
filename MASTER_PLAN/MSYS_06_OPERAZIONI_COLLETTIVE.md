# MSYS 06 - Operazioni collettive (livello 0)

> Sorgente: si modifica SOLO questo file `.md`, l'`.html` si rigenera con `GENERA_MASTER_PLAN.bat`.
> **Ultimo aggiornamento: 08/12/2026.** Pagina creata per dare contezza di cosa fa ogni bat collettivo, prima dispersi tra la radice MSYS e `STRUMENTI\`.
> Torna al [Master plan generale](MSYS_00_MASTER_PLAN.md) - regole in [#01b](MSYS_00_MASTER_PLAN.md#01b-regole-generali-valide-per-tutti-i-microprogetti) (R9) e [#08 Salvataggi](MSYS_00_MASTER_PLAN.md#08-salvataggi).

## 1 Cosa sono

Le operazioni collettive lavorano su **tutti i microprogetti insieme**, senza entrare in ogni cartella. Non sostituiscono i bat dei singoli microprogetti (`git_*.BAT`, `Zip_N70_*`): li coordinano.

Punto d'ingresso unico: **`NAVIGATORE_N01_PRINCIPALE.bat`**, nella cartella madre MSYS. Tutti gli altri bat stanno nella cartella 08_BAT. Lavora sul disco locale C:.

## 2 Il navigatore `NAVIGATORE_N01_PRINCIPALE.bat`

Il navigatore e' a lettere: `M` master plan, `G` git collettivo, `S` salvataggi, `R` profili Windows Terminal, `I` istruzioni d'uso; ogni voce apre un sottomenu, `0` torna al livello sopra. La tabella seguente descrive le operazioni, con i numeri della versione precedente; la corrispondenza con le lettere e':

| Operazione | Lettere nel navigatore |
|---|---|
| STATO | `G` poi `T` |
| PULL | `G` poi `P` |
| COMMIT (nuovo: solo locale, messaggio e SI, nessun push) | `G` poi `C` |
| PUSH | `G` poi `U` |
| MANIFESTI | `G` poi `F` |
| MASTER PLAN (apri / rigenera / microprogetti) | `M` poi `A` / `R` / `M` |
| COLLAUDO (solo a 64 bit: i database con codice a 32 bit puro sono esclusi e segnalati a parte) | `M` poi `C` |
| SALVATAGGI (tutti / un progetto) | `S` poi `T` / `U` |
| PROFILI (aggiorna / apri ACCESS MSYS) | `R` poi `A` / `O` |

| Voce | Script richiamato | Cosa fa | Scrive | Condizioni | Log |
|---|---|---|---|---|---|
| **1 STATO** | `STRUMENTI\AGGIORNA_TUTTO.ps1 -Azione STATO` | per ogni repository: branch, modifiche locali, commit avanti/indietro rispetto a GitHub (dopo un fetch) | niente | nessuna | solo a video |
| **2 PULL** | `AGGIORNA_TUTTO.ps1 -Azione PULL` | `git pull --ff-only` su ogni repository; mai forzato; elenca a fine corsa quelli da risolvere a mano | copie locali dei repository | connessione a GitHub | solo a video |
| **3 PUSH** | `AGGIORNA_TUTTO.ps1 -Azione PUSH` | invia su GitHub **solo** i repository con commit pendenti e senza divergenza; i divergenti sono saltati | GitHub | digitare `SI` per confermare | solo a video |
| **4 MANIFESTI** | `05_HASH\GENERA_MANIFEST_HASH.ps1 -Luogo UFFICIO` oppure `CASA` | manifest SHA-256 del codice puro (`OBJECT\`) di ogni microprogetto e hash totale (#14) | `05_HASH\` | scegliere il luogo | nessuno |
| **5 MASTER PLAN** | `AGGIORNA_TUTTO.ps1 -Azione MASTERPLAN`, che richiama `STRUMENTI\GENERA_MASTER_PLAN_GENERICO.ps1` per ogni microprogetto con `OBJECT\` | riscrive **solo** il blocco `GENERATO` (tabella di tabelle, query, form, report con Description) in `OBJECT\MASTER_PLAN\*_00_MASTER_PLAN.md`; il resto del file non si tocca | i `.md` dei microprogetti | database aperti in sola lettura (DAO); saltati i microprogetti senza database o senza marcatori | a video |
| **6 SALVATAGGI** | `STRUMENTI\SALVATAGGI_COLLETTIVI.ps1` | un archivio 7z con data per microprogetto in `06_SALVATAGGI\<sigla>_SALVATAGGI\`; non cancella mai un archivio esistente; esclude `AA_SALVATAGGI`, `AA_BACKUP_GITHUB`, `BACKUP_*`, `.ldb`, `.laccdb`, `~$*` | `06_SALVATAGGI\` | **Access chiuso** (altrimenti si ferma); digitare `SI` | `20_LOG\SALVATAGGI_LOG.txt` |
| **7 COPIA** | `STRUMENTI\COPIA_DA_GITHUB.ps1` | ricostruisce tutta la cartella MSYS da GitHub in una cartella nuova `MSYS_COPIA_<data-ora>` accanto a MSYS (radice, master plan e tutti i repository della mappa); non tocca MSYS, non sovrascrive | `MSYS_COPIA_<data-ora>\` fuori da MSYS | nessuna: crea solo cartelle nuove | `20_LOG\COPIA_DA_GITHUB_LOG.txt` |

Codici di uscita dei salvataggi: 0 = tutto salvato; 1 = alcuni errori; 2 = non eseguito (Access aperto o 7-Zip assente).

## 3 Dove stanno i file

| File | Posizione | Su GitHub? | Cosa è |
|---|---|---|---|
| `MSYS_COLLETTIVI.bat` | eliminato 08/12/2026 | sostituito dal navigatore `NAVIGATORE_N01_PRINCIPALE.bat` (radice) |
| `DOS_ATTIVA_TUTTI_PULL_GIT.bat` | 08_BAT | no | scorciatoia: lancia la voce 2 PULL |
| `DOS_ATTIVA_7ZIP_INCREMENTALE_INTERNO.bat` | 08_BAT | no | scorciatoia: lancia la voce 6 SALVATAGGI |
| `DOS_ATTIVA_TUTTI_GIT.bat` | eliminato 08/12/2026 | salvataggio git per cartella con elenco fisso, non piu presente: non sostituito |
| `AGGIORNA_TUTTO.bat` + `.ps1` | `STRUMENTI\` | sì | azioni 1-5 (STATO, PULL, MANIFESTI, MASTER PLAN, PUSH) |
| `SALVATAGGI_COLLETTIVI.ps1` | `STRUMENTI\` | sì | salvataggi 7z (voce 6) |
| `GENERA_MASTER_PLAN_GENERICO.ps1` | `STRUMENTI\` | sì | sezione generata del master plan di ogni microprogetto (voce 5) |

Le scorciatoie in 08_BAT richiamano sempre gli script versionati in `STRUMENTI\`: se cambia uno script, cambia anche il comportamento del menu.

## 4 Regole d'uso

1. **Un solo menu.** Ogni operazione che tocca più microprogetti sta nel navigatore `NAVIGATORE_N01_PRINCIPALE.bat` e in questa pagina. Un nuovo bat collettivo si aggiunge qui (con cosa fa, dove scrive, condizioni, log) e nel menu, nello stesso giorno.
2. **Mai forzare.** Il pull è solo `--ff-only`. Un repository divergente si risolve a mano, con una decisione esplicita (R7 e #08).
3. **Push solo con conferma.** Il PUSH chiede `SI` e invia solo i repository con commit pendenti e senza divergenza.
4. **Access chiuso** prima di collaudo e salvataggi (`MSACCESS` in esecuzione: lo script si ferma).
5. **Nessuna cancellazione.** I salvataggi aggiungono archivi con progressivo (`_2`, `_3`); non sovrascrivono.
6. **Casa = sviluppo, ufficio = uso** (R7). All'ufficio solo STATO, PULL e MANIFESTI UFFICIO; mai PUSH, mai salvataggi di sviluppo.
8. **Collaudo solo a 64 bit**: definizione unica in `CLAUDE.md` (radice MSYS), sezione 1.
7. **Log nel livello 20.** Tutti i log del navigatore e dei suoi strumenti vanno in `20_LOG\` (radice MSYS), mai in `08_BAT\` né in `06_SALVATAGGI\`: il registro del navigatore `NAVIGATORE_LOG.txt` (una riga per avvio, voce, comando, fine e uscita), il registro dei salvataggi `SALVATAGGI_LOG.txt`, e le trascrizioni `LOG_COLLAUDO_`, `LOG_SALVATAGGI_` e `LOG_RICOSTRUZIONE_MICRO_` con data e ora.

## 5 Sequenza consigliata

**A casa, prima di lavorare:** voce 1 STATO, poi voce 2 PULL.

**A casa, dopo le modifiche:**
1. voce 5 MASTER PLAN (se sono cambiati oggetti di un microprogetto);
2. chiudere Access e lanciare `COLLAUDO_MSYS.bat` (#13);
3. voce 4 MANIFESTI con luogo CASA (#14);
4. voce 3 PUSH, con `SI`;
5. voce 6 SALVATAGGI a fine giornata o prima di un intervento rischioso, con `SI`.

**All'ufficio:** voce 2 PULL, poi voce 4 MANIFESTI con luogo UFFICIO per il confronto (#14). Nessun PUSH e nessun salvataggio di sviluppo.

## 6 Stato al 08/12/2026

- Ultimo salvataggio collettivo registrato: 08/12/2026 13:07, **solo DF14** (3 archivi in `06_SALVATAGGI\DF14_SALVATAGGI\`). **Non risulta ancora un salvataggio completo di tutti i microprogetti.**
- Manifest ufficio generato (113 file); manifest casa da generare (#14).
- La voce 5 MASTER PLAN e la voce 6 SALVATAGGI non sono ancora state rilanciate dopo la riorganizzazione dell'8/12/2026.
