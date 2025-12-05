@echo off
cls

echo ===== PROSES DATA RECOVERY DIMULAI =====
echo.

set BASE=%userprofile%\Desktop
set SD=%BASE%\SimulasiDrive_D
set SC=%BASE%\SimulasiDrive_C

:: Nama folder berdasarkan tanggal & jam
set DATE=%date:~10,4%%date:~4,2%%date:~7,2%
set TIME=%time:~0,2%%time:~3,2%
set TIME=%TIME: =0%

set REC_FOLDER=DataRecovery_%DATE%_%TIME%
set TARGET=%SC%\%REC_FOLDER%

mkdir "%TARGET%"

echo Copying data...
xcopy "%SD%" "%TARGET%" /E /I /Y > "%TARGET%\recovery_log.txt"

echo ===== RECOVERY SELESAI ===== >> "%TARGET%\recovery_log.txt"
echo Waktu: %DATE% %time% >> "%TARGET%\recovery_log.txt"

echo.
echo Recovery complete!
pause