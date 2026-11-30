@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist "env\Scripts\conda-unpack.exe" goto :run
if exist "env\.unpacked" goto :run
echo 首次运行: 正在修复便携环境路径 (只需一次, 约1分钟)...
call "env\Scripts\conda-unpack.exe"
echo done > "env\.unpacked"
:run
start "" "%~dp0env\Scripts\suite2p.exe"
