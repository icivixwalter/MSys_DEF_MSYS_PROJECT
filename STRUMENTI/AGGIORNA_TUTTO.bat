@echo off
REM ============================================================
REM  AGGIORNA_TUTTO.bat - menu unico per tutto il progetto MSYS
REM  Richiama AGGIORNA_TUTTO.ps1 con l'azione scelta.
REM  Il push resta un passo separato: chiede conferma con SI.
REM ============================================================
setlocal
cd /d "%~dp0"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File AGGIORNA_TUTTO.ps1"

:menu
cls
echo ************************************************************
echo ***   AGGIORNA TUTTO MSYS
echo ************************************************************
echo   1  STATO        (solo lettura: modifiche e commit per repository)
echo   2  PULL         (pull --ff-only su tutti i repository)
echo   3  MANIFESTI    (rigenera manifest hash, chiede il luogo)
echo   4  MASTER PLAN  (aggiorna la sezione generata di ogni master plan)
echo   5  PUSH         (invia i repository con commit pendenti, con conferma)
echo   0  ESCI
echo ************************************************************
set "SCELTA="
set /p "SCELTA=Scelta: "

if "%SCELTA%"=="1" ( %PS% -Azione STATO & goto fine_azione )
if "%SCELTA%"=="2" ( %PS% -Azione PULL & goto fine_azione )
if "%SCELTA%"=="3" goto manifesti
if "%SCELTA%"=="4" ( %PS% -Azione MASTERPLAN & goto fine_azione )
if "%SCELTA%"=="5" ( %PS% -Azione PUSH & goto fine_azione )
if "%SCELTA%"=="0" goto fine
echo Scelta non valida.
pause
goto menu

:manifesti
set "LUOGO="
set /p "LUOGO=Luogo (UFFICIO o CASA): "
if /I "%LUOGO%"=="UFFICIO" ( %PS% -Azione MANIFESTI -Luogo UFFICIO & goto fine_azione )
if /I "%LUOGO%"=="CASA" ( %PS% -Azione MANIFESTI -Luogo CASA & goto fine_azione )
echo Luogo non valido: scrivi UFFICIO oppure CASA.
pause
goto menu

:fine_azione
echo.
echo --- azione completata ---
pause
goto menu

:fine
endlocal
exit /b 0
