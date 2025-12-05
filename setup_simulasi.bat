@echo off
cls

echo ===== MEMBUAT STRUKTUR PROJECT SIMULASI =====
echo.

set BASE=%userprofile%\Desktop
set SD=%BASE%\SimulasiDrive_D
set SC=%BASE%\SimulasiDrive_C

mkdir "%SD%"
mkdir "%SC%"

for /L %%i in (1,1,10) do (
    mkdir "%SD%\Folder_%%i"
    mkdir "%SD%\Folder_%%i\SubFolder_A"
    mkdir "%SD%\Folder_%%i\SubFolder_B"
    mkdir "%SD%\Folder_%%i\SubFolder_C"

    echo FILE >> "%SD%\Folder_%%i\SubFolder_A\dokumen_%%i_A.pdf"
    echo FILE >> "%SD%\Folder_%%i\SubFolder_A\data_%%i_A.csv"
    echo FILE >> "%SD%\Folder_%%i\SubFolder_A\catatan_%%i_A.txt"
    echo FILE >> "%SD%\Folder_%%i\SubFolder_A\laporan_%%i_A.docx"
    echo @echo off > "%SD%\Folder_%%i\SubFolder_A\aplikasi_%%i_A.bat"

    echo >> "%SD%\Folder_%%i\SubFolder_B\file1_%%i.bin"
    echo >> "%SD%\Folder_%%i\SubFolder_B\file2_%%i.jpg"
    echo >> "%SD%\Folder_%%i\SubFolder_B\file3_%%i.mp3"
    echo >> "%SD%\Folder_%%i\SubFolder_B\file4_%%i.log"
    echo >> "%SD%\Folder_%%i\SubFolder_B\file5_%%i.tmp"

    echo >> "%SD%\Folder_%%i\SubFolder_C\image_%%i.png"
    echo >> "%SD%\Folder_%%i\SubFolder_C\script_%%i.py"
    echo >> "%SD%\Folder_%%i\SubFolder_C\notes_%%i.md"
    echo >> "%SD%\Folder_%%i\SubFolder_C\backup_%%i.rar"
    echo >> "%SD%\Folder_%%i\SubFolder_C\data_%%i.json"
    echo >> "%SD%\Folder_%%i\SubFolder_C\music_%%i.wav"

    echo DB FILE >> "%SD%\Folder_%%i\database_%%i.db"
    echo CONFIG FILE >> "%SD%\Folder_%%i\config_%%i.ini"
)

echo.
echo Setup Selesai!
pause