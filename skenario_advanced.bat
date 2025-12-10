@echo off
title BACKUP SYSTEM
setlocal enabledelayedexpansion

REM ================================
REM KONFIGURASI EMAIL 
REM ================================
set EMAIL_TO=syalalasyf@gmail.com
set EMAIL_FROM=syifahidayat05@gmail.com
set EMAIL_PASS=xpmn spbc bnqu ccjy
REM ================================
REM LOKASI BACKUP
REM ================================
set sumber=%USERPROFILE%\Desktop\SimulasiDrive_D
set tujuan=%USERPROFILE%\Desktop\BackupResults
mkdir "%tujuan%" 2>nul

:MENU
cls
echo ==============================================
echo           MENU BACKUP SYSTEM
echo ==============================================
echo 1. Selective Backup
echo 2. Incremental Backup
echo 3. Scheduled Backup
echo 4. Exit
echo ==============================================
set /p pilih=Pilih menu (1-4): 

if "%pilih%"=="1" goto SELECTIVE
if "%pilih%"=="2" goto INCREMENTAL
if "%pilih%"=="3" goto SCHEDULE
if "%pilih%"=="4" exit

goto MENU

REM ============================================================
REM 1) SELECTIVE BACKUP
REM ============================================================
:SELECTIVE
cls
echo SELECTIVE BACKUP
echo ----------------------------------------------------
echo Folder Tersedia Di: %sumber%
dir "%sumber%" /b /ad
echo ----------------------------------------------------
set /p folder=Masukkan Nama Folder (atau * untuk semua): 

set hasil=%tujuan%\Selective_%date:/=-%_%time::=-%
mkdir "%hasil%"

echo Menyalin Folder: %folder%
xcopy "%sumber%\%folder%" "%hasil%\%folder%" /E /H /C /I /Y >nul

echo.
echo BACKUP SELESAI !!!. Lokasi: %hasil%

REM ============== EMAIL NOTIF OTOMATIS ==============
powershell -Command ^
"Send-MailMessage -To '%EMAIL_TO%' -From '%EMAIL_FROM%' -Subject 'Selective Backup selesai' -Body 'Selective backup folder %folder% selesai. Output: %hasil%' -SmtpServer 'smtp.gmail.com' -Port 587 -UseSsl -Credential (New-Object System.Management.Automation.PSCredential('%EMAIL_FROM%',(ConvertTo-SecureString '%EMAIL_PASS%' -AsPlainText -Force)))"

echo Email Notifikasi Terkirim !!!
pause
goto MENU



REM ============================================================
REM 2) INCREMENTAL BACKUP
REM ============================================================
:INCREMENTAL
cls
echo INCREMENTAL BACKUP
echo ----------------------------------------------------

set snap=%tujuan%\last_snapshot.txt
set newsnap=%tujuan%\new_snapshot.txt
set hasil=%tujuan%\Incremental_%date:/=-%_%time::=-%
mkdir "%hasil%" 2>nul

echo Membuat snapshot baru...
(for /r "%sumber%" %%f in (.) do echo %%~zf %%f) > "%newsnap%"

if not exist "%snap%" (
    echo Snapshot Pertama, Melakukan FULL Backup...
    xcopy "%sumber%" "%hasil%" /E /H /C /I /Y >nul
    copy "%newsnap%" "%snap%" >nul

    powershell -Command ^
    "Send-MailMessage -To '%EMAIL_TO%' -From '%EMAIL_FROM%' -Subject 'Incremental Backup (Full) selesai' -Body 'Full backup pertama selesai. Output: %hasil%' -SmtpServer 'smtp.gmail.com' -Port 587 -UseSsl -Credential (New-Object PSCredential('%EMAIL_FROM%',(ConvertTo-SecureString '%EMAIL_PASS%' -AsPlainText -Force)))"

    echo Email Notifikasi Terkirim !!!
    pause
    goto MENU
)

echo File Yang Berubah :
echo.
for /f "tokens=1,*" %%a in (%newsnap%) do (
    find "%%b" "%snap%" | find "%%a" >nul
    if errorlevel 1 (
        echo Updated: %%b
        copy "%%b" "%hasil%" >nul
    )
)

copy "%newsnap%" "%snap%" >nul

echo.
echo INCREMENTAL BACKUP SELESAI !!! Output: %hasil%

REM ============== EMAIL NOTIF ==============
powershell -Command ^
"Send-MailMessage -To '%EMAIL_TO%' -From '%EMAIL_FROM%' -Subject 'Incremental Backup selesai' -Body 'Incremental backup selesai. Output: %hasil%' -SmtpServer 'smtp.gmail.com' -Port 587 -UseSsl -Credential (New-Object PSCredential('%EMAIL_FROM%',(ConvertTo-SecureString '%EMAIL_PASS%' -AsPlainText -Force)))"

echo Email Notifikasi Terkirim !!!
pause
goto MENU



REM ============================================================
REM 3) SCHEDULED BACKUP
REM ============================================================
:SCHEDULE
cls
echo SCHEDULED BACKUP
echo ----------------------------------------------------
set /p menit=Backup Otomatis Setiap Berapa Menit? : 

schtasks /create /tn "AutoBackupUAS" /sc minute /mo %menit% /tr "%~dp0BackupSystem_AllInOne.bat" /f

echo Jadwal Backup Dibuat Setiap %menit% Menit.

REM ============== EMAIL NOTIF ==============
powershell -Command ^
"Send-MailMessage -To '%EMAIL_TO%' -From '%EMAIL_FROM%' -Subject 'Scheduled Backup Dibuat' -Body 'Scheduled Backup Telah Dibuat Setiap %menit% Menit.' -SmtpServer 'smtp.gmail.com' -Port 587 -UseSsl -Credential (New-Object PSCredential('%EMAIL_FROM%',(ConvertTo-SecureString '%EMAIL_PASS%' -AsPlainText -Force)))"

echo Email Notifikasi Terkirim !!!
pause
goto MENU