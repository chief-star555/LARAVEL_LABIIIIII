@echo off
chcp 65001 >nul
title Барахолка — демо-показ (без базы данных)
cd /d "%~dp0"

echo ============================================
echo   БАРАХОЛКА — демо-показ без базы данных
echo ============================================
echo.

python -c "import flask" >nul 2>&1
if errorlevel 1 (
    echo Ставлю Flask...
    python -m pip install flask
)

echo Сайт запускается... Открой в браузере http://127.0.0.1:5000
echo Чтобы остановить — закрой это окно или нажми Ctrl+C.
echo.
python demo.py

pause
