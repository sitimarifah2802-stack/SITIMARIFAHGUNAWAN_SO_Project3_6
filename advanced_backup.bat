@echo off
title ADVANCED BACKUP SYSTEM

:: === CONFIGURASI DASAR ===
set SOURCE=%userprofile%\Desktop\SimulasiDrive_D
set DEST=%userprofile%\Desktop\SimulasiDrive_C\DataBackup_Advanced

:: ==============================================
:: 1. SELECTIVE BACKUP (User memilih folder)
:: ==============================================
echo =========================================
echo        SELECTIVE BACKUP MODE
echo =========================================
echo Daftar folder yang tersedia:
echo.
for /D %%a in ("%SOURCE%\*") do (
    echo - %%~nxa
)
echo.
set /p FOLDER="Ketik nama folder yang ingin di-backup (contoh: Folder_3): "
if not exist "%SOURCE%\%FOLDER%" (
    echo.
    echo Folder tidak ditemukan!
    pause
    exit
)
echo Folder terpilih: %FOLDER%
echo.

:: ==============================================
:: 2. INCREMENTAL BACKUP
:: Backup hanya file yang berubah / baru
:: ==============================================
echo =========================================
echo        INCREMENTAL BACKUP
echo =========================================
set TARGET=%DEST%\%FOLDER%
if not exist "%TARGET%" mkdir "%TARGET%"
echo Membandingkan file...
for %%F in ("%SOURCE%\%FOLDER%\.") do (
    if not exist "%TARGET%\%%~nxF" (
        echo File baru: %%~nxF
        copy "%%F" "%TARGET%" >nul
    ) else (
        for %%A in ("%%F") do (
            for %%B in ("%TARGET%\%%~nxF") do (
                if %%~zA NEQ %%~zB (
                    echo File berubah: %%~nxF
                    copy "%%F" "%TARGET%" >nul
                )
            )
        )
    )
)
echo Incremental backup selesai!
echo.

:: ==============================================
:: 3. SCHEDULED BACKUP (otomatis tiap X menit)
::    -- GANTIAN: hybrid mode (opsi 1, 3, 5)
::    - Ctrl+C -> tekan N untuk lanjut ke Email Notification
::    - Bisa berhenti otomatis setelah LIMIT kali (0 = infinite)
::    - Bisa stop rapi dengan mengetik X lalu ENTER
:: ==============================================
echo =========================================
echo        SCHEDULED BACKUP MODE
echo =========================================
set /p INTERVAL="Backup otomatis tiap berapa menit? (contoh: 2): "

echo.
set /p LIMIT="Backup otomatis mau dijalankan berapa kali? (isi 0 untuk infinite): "

:: Validasi kecil: jika kosong set default 0
if "%INTERVAL%"=="" set INTERVAL=0
if "%LIMIT%"=="" set LIMIT=0

:: Konversi menit ke detik (jika INTERVAL=0 maka DELAY=0)
set /a DELAY=%INTERVAL% * 60
set COUNT=0

echo.
echo Backup otomatis aktif.
echo Tekan [X] lalu ENTER untuk berhenti dengan rapi.
echo Atau tekan CTRL + C lalu tekan N untuk lanjut ke Email Notification.
echo.

:schedule_loop
set /a COUNT+=1

echo.
echo === Backup ke-%COUNT% dimulai ===
xcopy "%SOURCE%\%FOLDER%" "%TARGET%" /D /Y /E >nul
echo Selesai!

:: Jika LIMIT tidak 0 dan sudah mencapai limit ? selesai
if %LIMIT% NEQ 0 if %COUNT% GEQ %LIMIT% goto schedule_done

:: Jika DELAY 0 berarti user memilih tidak menunggu (langsung lanjut), 
:: namun kita tetap memberikan opsi stop rapi.
if %DELAY% EQU 0 (
    echo (Ketik X lalu ENTER untuk stop, atau tekan ENTER untuk lanjut)
    set INPUT=
    set /p INPUT="> "
    if /I "%INPUT%"=="X" goto schedule_done
    goto schedule_loop
)

echo Menunggu %INTERVAL% menit...
echo (Ketik X lalu ENTER untuk stop) 
timeout /t %DELAY% /nobreak >nul

:: Setelah timeout, beri kesempatan user mengetik X untuk stop.
:: NOTE: set /p akan wait for input; if user presses ENTER quickly, it continues.
set INPUT=
set /p INPUT="> "
if /I "%INPUT%"=="X" goto schedule_done

goto schedule_loop

:schedule_done
echo.
echo Scheduled backup selesai!
goto send_email

:: ==============================================
:: 4. EMAIL NOTIFICATION (Requires PowerShell)
:: ==============================================
:send_email
powershell -Command ^
"Send-MailMessage -To 'emailtujuan@gmail.com' -From 'pengirim@gmail.com' -Subject 'Backup selesai' -Body 'Proses backup folder %FOLDER% selesai.' -SmtpServer 'smtp.gmail.com' -Port 587 -UseSsl -Credential (New-Object System.Management.Automation.PSCredential('pengirim@gmail.com',(ConvertTo-SecureString 'PASSWORD_EMAIL' -AsPlainText -Force)))"
echo Email notifikasi terkirim!
pause