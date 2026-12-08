# MSYS 08 - Profili di Windows Terminal (livello 0)

> Sorgente: si modifica SOLO questo file `.md`, l'`.html` si rigenera con `GENERA_MASTER_PLAN.bat`.
> **Ultimo aggiornamento: 08/12/2026.** Descrive i profili di Windows Terminal usati per aprire ogni microprogetto con Claude Code: dove sono i file, cosa contengono, come si installano e come si aggiungono.
> Torna al [Master plan generale](MSYS_00_MASTER_PLAN.md) - guida per orientarsi in [MSYS_07](MSYS_07_GUIDA_CONSULTAZIONE.md).

## 1 Cosa sono

Un **profilo** di Windows Terminal e' una voce che dice: apri una scheda con questo nome, con questo colore, nella cartella del microprogetto, e lancia `claude`. Con un profilo si apre il microprogetto giusto senza cercarlo a mano.

Ogni profilo ha:
- **nome** (`name`, es. `ACCESS TB12`), con cui si richiama: `wt -p "ACCESS TB12"`;
- **titolo della scheda** (`tabTitle`), uguale al nome;
- **colore della scheda** (`tabColor`), preso dalla tavolozza dello script;
- **cartella di partenza** (`startingDirectory`), la cartella `MDB` del microprogetto;
- **comando di avvio** (`commandline`), uguale per tutti: vedi sezione 4;
- **identificativo** (`guid`), univoco: e' la chiave con cui lo script riconosce il profilo.

## 2 Dove stanno i file

| File | Posizione | Su GitHub? | Ruolo |
|---|---|---|---|
| `settings.json` di Windows Terminal | `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json` | no (e' del PC) | il file che Windows Terminal legge: contiene i profili. **Non modificarlo a mano**: lo scrive lo script |
| `AGGIORNA_PROFILI_WT.ps1` | 08_BAT | no (radice non repository) | script che crea/aggiorna i profili. Contiene la lista `$defs` e la tavolozza `$colori` |
| `AGGIORNA_PROFILI_WT.bat` | 08_BAT | no | lancia lo script con `powershell` e chiude con `pause` |
| `AVVIA_CLAUDE_MSYS_ACCESS.bat` | 08_BAT | no | apre una scheda con il profilo `ACCESS MSYS` (`wt -p "ACCESS MSYS"`) |
| `settings.json.bak-AAAAMMGG-HHMMSS` | accanto a `settings.json` | no | copia di sicurezza creata dallo script prima di ogni scrittura |

## 3 Profili definiti

Lo script `AGGIORNA_PROFILI_WT.ps1` crea o aggiorna questi sette profili. La chiave e' il `guid`: lo script tocca solo i profili con questi guid e lascia gli altri.

| Profilo (`name`) | Colore | Cartella di partenza (`startingDirectory`) | Guid |
|---|---|---|---|
| `ACCESS TB12` | Blu `#2F80ED` | `MSYS\03_ARCHIVI_TB\MSys_TB12_FILES\MDB` | `{5a7d1f20-3c4b-4e8a-9f10-7b2c3d4e5f01}` |
| `ACCESS TB01` | Arancio `#F2994A` | `MSYS\03_ARCHIVI_TB\MSys_TB01_PROGETTI\MDB` | `{5a7d1f21-3c4b-4e8a-9f10-7b2c3d4e5f02}` |
| `ACCESS MSYS` | Viola `#9B51E0` | `MSYS` (radice, nessun `MDB`) | `{5a7d1f22-3c4b-4e8a-9f10-7b2c3d4e5f03}` |
| `ACCESS TB30` | Verde `#27AE60` | `MSYS\03_ARCHIVI_TB\Msys_TB30_UTIL\MDB` | `{5a7d1f23-3c4b-4e8a-9f10-7b2c3d4e5f04}` |
| `ACCESS TB40` | Rosso `#EB5757` | `MSYS\03_ARCHIVI_TB\MSys_TB40_PROG\MDB` | `{5a7d1f24-3c4b-4e8a-9f10-7b2c3d4e5f05}` |
| `ACCESS TB99` | Azzurro `#56CCF2` | `MSYS\03_ARCHIVI_TB\MSys_TB99_LINK\MDB` | `{5a7d1f25-3c4b-4e8a-9f10-7b2c3d4e5f06}` |
| `ACCESS TB06` | Rosa `#F06292` | `MSYS\03_ARCHIVI_TB\MSys_TB06_MENU\MDB` | `{5a7d1f26-3c4b-4e8a-9f10-7b2c3d4e5f07}` |

Tutti i profili hanno font di dimensione 14 e non sono nascosti. Il profilo predefinito di Windows Terminal non viene toccato dallo script.

**Regola dei percorsi.** Le cartelle dei profili devono seguire la struttura di `struttura_repository.txt` (vedi [MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md)). Dal 08/12/2026 i microprogetti TB stanno in `03_ARCHIVI_TB\`: un percorso senza quel livello non esiste. Lo script si ferma se una cartella manca e non scrive nulla.

## 4 Comando di avvio

Ogni profilo lancia:

```
%SystemRoot%\System32\cmd.exe /k chcp 65001 >nul & set CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1 & claude
```

- `chcp 65001`: codifica UTF-8, perche' i nomi con accenti si vedano bene;
- `set CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1`: Claude Code non cambia il titolo della scheda (resta quello del profilo);
- `claude`: avvia Claude Code nella cartella di partenza.

## 5 Come impostarli (prima volta o dopo una modifica)

1. Facoltativo: chiudi le schede di Windows Terminal aperte con i profili ACCESS. Lo script tocca solo i sette guid della sezione 3 e lascia gli altri profili come sono; le schede gia' aperte non cambiano.
2. Lancia `AGGIORNA_PROFILI_WT.bat` (doppio clic da 08_BAT, oppure dal navigatore: R, poi A). La finestra mostra:
   - la cartella del backup creato;
   - `settings.json aggiornato e valido.`;
   - l'elenco dei profili con il colore.
3. Se compare `CARTELLA NON TROVATA per ...`, lo script non ha scritto nulla: correggi il percorso in `$defs` (o sposta la cartella) e rilancia.
4. Riapri Windows Terminal: nel menu `+` compaiono i profili `ACCESS ...`.
5. Verifica da riga di comando: `wt -p "ACCESS TB12"` apre la scheda nella cartella giusta.

**Sicurezza.** Lo script copia `settings.json` in `settings.json.bak-<data>-<ora>` prima di scrivere. Scrive in UTF-8 senza BOM e rilegge il file: se non e' valido, ripristina il backup e segnala l'errore.

**Ripristino a mano.** Se qualcosa va storto: chiudi Windows Terminal, copia il file `settings.json.bak-...` sopra `settings.json` (con lo stesso nome) e riapri.

## 6 Come aggiungere un profilo

1. Crea o verifica la cartella del microprogetto (con la sua `MDB`) e la voce in [MSYS_05](MSYS_05_STRUTTURA_E_COLLEGAMENTI.md).
2. In `AGGIORNA_PROFILI_WT.ps1` copia un blocco di `$defs` e cambia:
   - `guid`: nuovo, univoco, nel formato `{xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx}` (si puo' generare con `[guid]::NewGuid()` in PowerShell);
   - `name` e `tabTitle`: `ACCESS <CODICE>`;
   - `tabColor`: un colore della tavolozza `$colori` (`$colori.Verde`, ...);
   - `startingDirectory`: `(Join-Path $archivi '<CARTELLA>\MDB')`.
3. Lancia `AGGIORNA_PROFILI_WT.bat` e verifica l'elenco a video.
4. Aggiorna questa pagina (sezione 3) con il nuovo profilo.

## 7 Stato al 08/12/2026

- Lo script e' stato corretto: i sei profili TB ora puntano a `03_ARCHIVI_TB\`. Verificato in sola lettura: sintassi corretta e tutti e sette i percorsi esistono.
- **Non ancora eseguito.** Le impostazioni di Windows Terminal sul PC mostrano ancora i percorsi vecchi (senza `03_ARCHIVI_TB\`) per i sei profili TB. Per allinearle va lanciato `AGGIORNA_PROFILI_WT.bat` (sezione 5).
- Il profilo `ACCESS MSYS` era gia' corretto.
- Non e' stato verificato se altri bat o collegamenti citano ancora percorsi senza `03_ARCHIVI_TB\`: da controllare con una ricerca nella radice MSYS.
