@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist "env\python.exe" ( echo Environment not set up yet. Please run setup-env.bat first. & pause & exit /b 1 )
if not exist "env\.unpacked" ( call "env\Scripts\conda-unpack.exe" & echo done > "env\.unpacked" )
start "" "%~dp0env\Scripts\suite2p.exe"
