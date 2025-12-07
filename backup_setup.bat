@echo off
setlocal enabledelayedexpansion
set SOURCE_DIR=C:\SimulasiDrive_D
set BASE_TARGET_DIR=C:\SimulasiDrive_C

set TANGGAL_HARI_INI=%date:~-4,4%%date:~-7,2%%date:~-10,2%
set WAKTU_JAM_MENIT=%time:~0,2%%time:~3,2%

set TARGET_FOLDER_NAME=DataRecovery_%TANGGAL_HARI_INI%_%WAKTU_JAM_MENIT%
set FINAL_TARGET_DIR=%BASE_TARGET_DIR%\%TARGET_FOLDER_NAME%

echo.
echo ===================================
echo [START] PROSES SETUP (PENCADANGAN)
echo ===================================

if not exist "%FINAL_TARGET_DIR%" mkdir "%FINAL_TARGET_DIR%"
echo Folder cadangan dibuat di: "%FINAL_TARGET_DIR%"

echo.
echo === Menyalin Data (BACKUP) ===
echo Mencadangkan seluruh data dari %SOURCE_DIR% ke %FINAL_TARGET_DIR%

xcopy "%SOURCE_DIR%\*" "%FINAL_TARGET_DIR%\" /E /I /H /Y /C
REM /E: Salin Subfolder, termasuk yang kosong.
REM /I: Anggap tujuan adalah folder jika belum ada.
REM /H: Salin file tersembunyi dan sistem.
REM /Y: Tekan konfirmasi overwrite file.
REM /C: Lanjutkan menyalin meskipun ada error.

echo.
echo SETUP BERHASIL!
echo Data sumber (%SOURCE_DIR%) telah dicadangkan.
echo ===================================

pause