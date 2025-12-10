@echo off
echo ================================
echo   SIMULASI STRUKTUR FOLDER
echo ================================

:: Pindah ke Desktop
cd /d "C:\Users\arsyifa\Desktop"

:: Buat folder utama
mkdir SimulasiDrive_D
cd SimulasiDrive_D

:: Loop 1–10
for %%i in (1 2 3 4 5 6 7 8 9 10) do (

    echo Membuat Folder_%%i ...
    mkdir Folder_%%i
    cd Folder_%%i

    :: Buat subfolder
    mkdir SubFolder_A SubFolder_B SubFolder_C

    :: ---------------- SubFolder A ----------------
    cd SubFolder_A
    echo laporan A %%i > laporan_%%i_A.docx
    echo data A %%i > data_%%i_A.csv
    echo catatan A %%i > catatan_%%i_A.txt
    echo script A %%i > script_%%i_A.py
    echo konfigurasi A %%i > konfigurasi_%%i_A.ini
    cd ..

    :: ---------------- SubFolder B ----------------
    cd SubFolder_B
    echo dokumen B %%i > dokumen_%%i_B.pdf
    echo data B %%i > data_%%i_B.csv
    echo catatan B %%i > catatan_%%i_B.txt
    echo batch B %%i > aplikasi_%%i_B.bat
    echo python B %%i > script_%%i_B.py
    cd ..

    :: ---------------- SubFolder C ----------------
    cd SubFolder_C
    echo laporan C %%i > laporan_%%i_C.docx
    echo dokumen C %%i > dokumen_%%i_C.pdf
    echo data C %%i > data_%%i_C.csv
    echo catatan C %%i > catatan_%%i_C.txt
    echo konfigurasi C %%i > config_%%i_C.ini
    echo script C %%i > script_%%i_C.py
    cd ..

    :: -------- Root File Folder (DB + INI) --------
    echo ini database Folder %%i > database_%%i.db
    echo konfigurasi Folder %%i > config_%%i.ini

    cd ..
)

echo.
echo SIMULASI SELESAI DIBUAT !!!
echo Silahkan Cek di Desktop !!!
pause