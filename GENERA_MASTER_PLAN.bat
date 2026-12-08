@echo off
rem ==========================================================================
rem  GENERA_MASTER_PLAN - aggiorna il master plan MSYS
rem   1) inventario in SOLA LETTURA di tutti i database dei microprogetti
rem      (STRUMENTI\inventario_msys.ps1 -> MDB\INPUTS\inventario.json)
rem   2) MASTER_PLAN\*.md -> *.html  e  MSYS_01_INVENTARIO.md generato dal json
rem  Si modifica SOLO MASTER_PLAN\MSYS_00_MASTER_PLAN.md (e gli altri .md scritti a mano)
rem ==========================================================================
cd /d "%~dp0"
echo === 1) inventario dei database (sola lettura)
powershell -NoProfile -ExecutionPolicy Bypass -File "STRUMENTI\inventario_msys.ps1"
echo.
echo === struttura delle cartelle e collegamenti tra microprogetti (sola lettura)
powershell -NoProfile -ExecutionPolicy Bypass -File "STRUMENTI\struttura_msys.ps1"
echo.
echo === 2) pagine html
where py >nul 2>nul
if %errorlevel%==0 (py -3 "STRUMENTI\genera_master_plan.py") else (python "STRUMENTI\genera_master_plan.py")
echo.
echo === 3) richiami nei master plan dei microprogetti e menu ad albero unico (R6)
if %errorlevel%==0 (py -3 "STRUMENTI\richiami_msys.py") else (python "STRUMENTI\richiami_msys.py")
if %errorlevel%==0 (py -3 "STRUMENTI\menu_msys.py") else (python "STRUMENTI\menu_msys.py")
echo.
echo Apri: MASTER_PLAN\MSYS_00_MASTER_PLAN.html
pause
