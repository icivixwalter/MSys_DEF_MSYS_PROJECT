@echo off
rem ==========================================================================
rem  COLLAUDO_MSYS - controlla tutti i database dei microprogetti MSYS
rem   1) STRUMENTI\collaudo_msys.ps1: su COPIE in %TEMP% (i database veri non si aprono)
rem      collegamenti rotti, riferimenti VBA mancanti, Declare senza PtrSafe, compilazione
rem      -> MDB\INPUTS\collaudo.json  e  MASTER_PLAN\MSYS_03_COLLAUDO.md
rem   2) pagine html del master plan
rem  Solo a 64 bit: i database con codice a 32 bit sono esclusi e segnalati (non collaudati).
rem  Chiudere Access prima di lanciarlo. Dura alcuni minuti.
rem ==========================================================================
cd /d "%~dp0"
rem da un cmd a 32 bit (es. lanciato da Total Commander) Access e DAO non sono visibili: si usa PowerShell a 64 bit
set "PSX=powershell"
if exist "%WINDIR%\Sysnative\WindowsPowerShell\v1.0\powershell.exe" set "PSX=%WINDIR%\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
echo === collaudo completo: database, struttura, pagine html (log in 20_LOG)
"%PSX%" -NoProfile -ExecutionPolicy Bypass -File "STRUMENTI\collaudo_completo.ps1"
echo.
echo Apri: MASTER_PLAN\MSYS_03_COLLAUDO.html
pause
