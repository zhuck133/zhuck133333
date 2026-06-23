@echo off
chcp 65001 >nul
cd /d "%~dp0"
python314\python.exe run_server.py
pause
