@echo off
setlocal enabledelayedexpansion
cls

echo ===== ADVANCED RECOVERY PROCESS =====
echo.

:: Lokasi dasar
set BASE=%userprofile%\Desktop
set SOURCE=%BASE%\SimulasiDrive_D
set DESTBASE=%BASE%\SimulasiDrive_C

:: Membuat folder recovery
set DATE=%date:~10,4%%date:~4,2%%date:~7,2%
set TIME=%time:~0,2%%time:~3,2%
set TIME=%TIME: =0%

set REC=DataRecovery_%DATE%_%TIME%
set DEST=%DESTBASE%\%REC%

if not exist "%DEST%" mkdir "%DEST%"

echo Mencari file .pdf dan .docx...
echo.

:: HITUNG TOTAL FILE
set COUNT=0

for /R "%SOURCE%" %%F in (*.pdf) do (
    set /a COUNT+=1
)
for /R "%SOURCE%" %%F in (*.docx) do (
    set /a COUNT+=1
)

echo Total file yang akan dibackup: !COUNT!
echo.

echo ===== MEMULAI BACKUP =====

set DONE=0

:: BACKUP PDF
for /R "%SOURCE%" %%F in (*.pdf) do (
    set /a DONE+=1
    call :progress !DONE! !COUNT!

    xcopy "%%F" "%DEST%\" /Y >nul

    for %%A in ("%%F") do echo %%~nxA — SIZE: %%~zA bytes >> "%DEST%\verify_log.txt"
)

:: BACKUP DOCX
for /R "%SOURCE%" %%F in (*.docx) do (
    set /a DONE+=1
    call :progress !DONE! !COUNT!

    xcopy "%%F" "%DEST%\" /Y >nul

    for %%A in ("%%F") do echo %%~nxA — SIZE: %%~zA bytes >> "%DEST%\verify_log.txt"
)

echo.
echo Membuat ZIP...
powershell -command "Compress-Archive -Path '%DEST%\*' -DestinationPath '%DEST%.zip'"


echo.
echo ===== PROSES SELESAI =====
echo Hasil backup: %DEST%.zip
echo Log verifikasi: verify_log.txt

pause
exit


:progress
setlocal
set DONE=%1
set TOTAL=%2
set /a PCT=(DONE*100)/TOTAL

set BAR=
for /L %%A in (1,1,10) do (
    if %%A LEQ !PCT! set BAR=!BAR!¦
)

echo [!BAR!] !PCT!%% (!DONE! / !TOTAL!)
endlocal
goto :eof