@echo off
setlocal enabledelayedexpansion

echo ================================================
echo        PROSES DATA RECOVERY (INTERMEDIATE)
echo ================================================
echo.

:: ----- LOKASI SUMBER DAN TUJUAN -----
set "sumber=%USERPROFILE%\Desktop\SimulasiDrive_D"
set "tujuan=%USERPROFILE%\Desktop\SimulasiDrive_C"

:: ----- FILTER: Backup hanya PDF & DOCX -----
set "filter1=*.pdf"
set "filter2=*.docx"

:: ----- GENERATE NAMA BACKUP AMAN -----
set "datesafe=%date:/=-%"
set "datesafe=%datesafe: =%"
set "timesafe=%time::=-%"
set "timesafe=%timesafe: =%"
set "timesafe=%timesafe:.=%"
set "backup=RECOVERY_%datesafe%_%timesafe%"

mkdir "%tujuan%\%backup%"
echo Folder backup dibuat: %tujuan%\%backup%
echo.

:: ----- HITUNG TOTAL FILE (PDF + DOCX) -----
echo Menghitung jumlah file yang akan dibackup...
set /a total=0

for /r "%sumber%" %%A in (%filter1%) do set /a total+=1
for /r "%sumber%" %%A in (%filter2%) do set /a total+=1

echo Total file yang cocok: !total!
echo.

if !total! equ 0 (
    echo Tidak ada file PDF atau DOCX. Recovery dibatalkan.
    pause
    exit /b
)

:: ----- BACKUP + PROGRESS COUNTER -----
set /a count=0
echo Memulai backup...

for /r "%sumber%" %%A in (%filter1%) do (
    set /a count+=1
    echo [!count!/!total!] Menyalin: %%~nxA
    xcopy "%%A" "%tujuan%\%backup%\" /I /Y >nul
)

for /r "%sumber%" %%A in (%filter2%) do (
    set /a count+=1
    echo [!count!/!total!] Menyalin: %%~nxA
    xcopy "%%A" "%tujuan%\%backup%\" /I /Y >nul
)

echo.
echo Backup selesai!
echo.

:: ----- VERIFIKASI FILE SIZE -----
echo ==============================
echo VERIFIKASI FILE SIZE
echo ==============================

set "log=%tujuan%\%backup%\verification_log.txt"
echo Verification Log > "%log%"

for %%A in ("%tujuan%\%backup%\*") do (
    echo %%~nxA - %%~zA bytes >> "%log%"
)

echo File size telah dicatat di verification_log.txt
echo.

:: ----- COMPRESS KE ZIP -----
echo Membuat file ZIP...
powershell -command "Compress-Archive -Path '%tujuan%\%backup%\*' -DestinationPath '%tujuan%\%backup%.zip' -Force"

echo ZIP selesai dibuat: %backup%.zip
echo.

echo =====================================
echo RECOVERY SELESAI !!!
echo Semua proses tercatat di folder backup.
pause

endlocal