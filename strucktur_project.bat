@echo off
setlocal enabledelayedexpansion
REM --- SCRIPT MEMBUAT STRUKTUR PROYEK SIMULASI DATA RECOVERY ---

REM Variabel untuk lokasi folder (Sesuai Skema Project)
set BASE_DIR=C:\SimulasiDrive_D
set BACKUP_DIR=C:\SimulasiDrive_C

echo.
echo =======================================================
echo MEMBUAT STRUKTUR DATA: 10 Folder Utama, 180 File
echo =======================================================

REM Membuat folder dasar (Simulasi Drive D dan C)
if not exist "%BASE_DIR%" mkdir "%BASE_DIR%"
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
cd /d "%BASE_DIR%"

echo Sumber Data (SimulasiDrive_D): %BASE_DIR%
echo Tujuan Backup (SimulasiDrive_C): %BACKUP_DIR%

REM --- LOOP UNTUK 10 FOLDER UTAMA (%%i = 1 hingga 10) ---
for /L %%i in (1,1,10) do (
    set MAIN_FOLDER=Folder_%%i
    mkdir "!MAIN_FOLDER!"
    echo.
    echo Membuat Folder Utama: !MAIN_FOLDER!

    REM --- LOOP UNTUK 3 SUB FOLDER PER FOLDER UTAMA (%%j = A, B, C) ---
    for %%j in (A B C) do (
        set SUB_FOLDER=!MAIN_FOLDER!\SubFolder_%%j
        mkdir "!SUB_FOLDER!"

        REM --- MEMBUAT 6 FILE DENGAN BERBAGAI FORMAT DI SETIAP SUB FOLDER ---
        REM Total 30 Sub Folder * 6 File = 180 File
        
        REM File 1: PDF (Contoh: dokumen_1_A.pdf)
        echo Dummy PDF for Folder %%i > "!SUB_FOLDER!\dokumen_%%i_%%j.pdf"

        REM File 2: CSV (Contoh: data_1_A.csv)
        echo data_A,data_B,data_C > "!SUB_FOLDER!\data_%%i_%%j.csv"

        REM File 3: TXT (Contoh: catatan_1_A.txt)
        echo Ini adalah file teks catatan. >> "!SUB_FOLDER!\catatan_%%i_%%j.txt"

        REM File 4: DOCX (Contoh: laporan_1_A.docx - Simulasi)
        echo Laporan Word Simulasi. >> "!SUB_FOLDER!\laporan_%%i_%%j.docx"

        REM File 5: BAT (Contoh: aplikasi_1_A.bat)
        echo @echo off > "!SUB_FOLDER!\aplikasi_%%i_%%j.bat"

        REM File 6: LOG (Jenis tambahan untuk memenuhi 6 file)
        echo Log Transaksi: Sukses. >> "!SUB_FOLDER!\log_simulasi_%%i_%%j.log"
    )

    REM --- FILE TAMBAHAN DI FOLDER UTAMA (Hanya di Folder_1 untuk simulasi) ---
    if %%i EQU 1 (
        echo database dummy >> "!MAIN_FOLDER!\database_1.db"
        echo [Setting] > "!MAIN_FOLDER!\config_1.ini"
        echo Version=1.0 >> "!MAIN_FOLDER!\config_1.ini"
    )
)

echo.
echo =======================================================
echo STRUKTUR PROYEK TELAH SELESAI DIBUAT!
echo Total: 10 Folder Utama, 30 Subfolder, ~180 File.
echo =======================================================
pause