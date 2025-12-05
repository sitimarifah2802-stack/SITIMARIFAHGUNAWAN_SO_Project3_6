@echo off
cls

echo ===== MEMBUAT STRUKTUR PROJECT SIMULASI =====
echo.

:: Lokasi project di Desktop
set BASE=%userprofile%\Desktop

:: Folder utama
set SD=%BASE%\SimulasiDrive_D
set SC=%BASE%\SimulasiDrive_C

echo Membuat folder SimulasiDrive_D dan SimulasiDrive_C...
mkdir "%SD%"
mkdir "%SC%"

echo.
echo Membuat 10 Folder Utama + 3 Subfolder di setiap folder...
echo.

for /L %%i in (1,1,10) do (
    echo Membuat Folder_%%i

    mkdir "%SD%\Folder_%%i"
    mkdir "%SD%\Folder_%%i\SubFolder_A"
    mkdir "%SD%\Folder_%%i\SubFolder_B"
    mkdir "%SD%\Folder_%%i\SubFolder_C"

    :: File di SubFolder_A (5 file)
    echo File A > "%SD%\Folder_%%i\SubFolder_A\dokumen_%%i_A.pdf"
    echo File A > "%SD%\Folder_%%i\SubFolder_A\data_%%i_A.csv"
    echo File A > "%SD%\Folder_%%i\SubFolder_A\catatan_%%i_A.txt"
    echo File A > "%SD%\Folder_%%i\SubFolder_A\laporan_%%i_A.docx"
    echo @echo off > "%SD%\Folder_%%i\SubFolder_A\aplikasi_%%i_A.bat"

    :: File SubFolder_B (5 file random format)
    echo > "%SD%\Folder_%%i\SubFolder_B\file1_%%i.bin"
    echo > "%SD%\Folder_%%i\SubFolder_B\file2_%%i.jpg"
    echo > "%SD%\Folder_%%i\SubFolder_B\file3_%%i.mp3"
    echo > "%SD%\Folder_%%i\SubFolder_B\file4_%%i.log"
    echo > "%SD%\Folder_%%i\SubFolder_B\file5_%%i.tmp"

    :: File SubFolder_C (6 file random format)
    echo > "%SD%\Folder_%%i\SubFolder_C\image_%%i.png"
    echo > "%SD%\Folder_%%i\SubFolder_C\script_%%i.py"
    echo > "%SD%\Folder_%%i\SubFolder_C\notes_%%i.md"
    echo > "%SD%\Folder_%%i\SubFolder_C\backup_%%i.rar"
    echo > "%SD%\Folder_%%i\SubFolder_C\data_%%i.json"
    echo > "%SD%\Folder_%%i\SubFolder_C\music_%%i.wav"

    :: File utama
    echo DB FILE > "%SD%\Folder_%%i\database_%%i.db"
    echo CONFIG FILE > "%SD%\Folder_%%i\config_%%i.ini"
)

echo.
echo Membuat folder Recovery otomatis...
set DATE_FOLDER=%date:~10,4%%date:~4,2%%date:~7,2%_%time:~0,2%%time:~3,2%
set DATE_FOLDER=%DATE_FOLDER: =0%

mkdir "%SC%\DataRecovery_%DATE_FOLDER%"

echo.
echo ===== SELESAI MEMBUAT STRUKTUR PROJECT =====
echo Lokasi:
echo   %SD%
echo   %SC%
echo.
pause