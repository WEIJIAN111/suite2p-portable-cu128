@echo off
chcp 65001 >nul
cd /d "%~dp0"
if exist "env\python.exe" ( echo 环境已解压, 直接用 启动Suite2p.bat & pause & exit /b 0 )
echo 正在解压 env-packed.zip 到 env 文件夹 (约6-7GB, 不联网, 请等待)...
powershell -NoProfile -Command "Expand-Archive -LiteralPath 'env-packed.zip' -DestinationPath 'env' -Force"
if not exist "env\python.exe" ( echo 解压失败, 请用 7-Zip 手动解压 env-packed.zip 到 env 文件夹 & pause & exit /b 1 )
call "env\Scripts\conda-unpack.exe"
echo done > "env\.unpacked"
echo 完成! 以后双击 启动Suite2p.bat 即可.
pause
