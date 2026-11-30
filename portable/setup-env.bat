@echo off
chcp 65001 >nul
cd /d "%~dp0"
if exist "env\python.exe" ( echo Environment already set up. & pause & exit /b 0 )
echo Extracting environment (about 5.6 GB, no internet needed, please wait)...
powershell -NoProfile -Command "Expand-Archive -LiteralPath 'env-packed.zip' -DestinationPath 'env' -Force"
if not exist "env\python.exe" ( echo Extraction failed. Please extract env-packed.zip into an env folder manually with 7-Zip. & pause & exit /b 1 )
call "env\Scripts\conda-unpack.exe"
echo done > "env\.unpacked"
echo.
echo Done! From now on, double-click start-suite2p.bat in this folder.
pause
