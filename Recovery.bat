@echo off
echo Memulai proses Data Recovery...
robocopy "C:\simulasiDrive_D" "C:\SimulasiDrive_C" /E /Z /V /LOG:recovery_log.txt /TEE
echo Proses Recovery Selesai. Cek recovery_log.txt untuk detail.
pause