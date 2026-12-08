# MSys_AA_PROJECT_E_MASTER_PLAN

Master plan del progetto complessivo MSYS (cartella principale MASTER `..\`).

| File | Cosa contiene |
|---|---|
| `Project_AA_PROJECT_MASTER.sublime-project` | apre il master plan e tutte le cartelle MSYS in Sublime |
| `MASTER_PLAN\MSYS_00_MASTER_PLAN.md` | **sorgente** del master plan: si modifica solo questo |
| `MASTER_PLAN\MSYS_00_MASTER_PLAN.html` | pagina generata (non modificare) |
| `MASTER_PLAN\MSYS_01_INVENTARIO.md/.html` | inventario automatico di tutti i database (generato, non modificare) |
| `GENERA_MASTER_PLAN.bat` | rifa' l'inventario (sola lettura) e rigenera tutte le pagine html |
| `STRUMENTI\inventario_msys.ps1` | legge con DAO in sola lettura tutti i `MDB\*.mdb` dei microprogetti -> `DATI\inventario.json` |
| `STRUMENTI\genera_master_plan.py` | `.md` -> `.html` e inventario `.md` dal json |

Per aggiungere un capitolo: nuovo file `MASTER_PLAN\MSYS_nn_TITOLO.md`, poi `GENERA_MASTER_PLAN.bat`
(compare da solo nel menu in alto delle pagine).
