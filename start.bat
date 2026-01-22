@echo off
chcp 65001 >nul
title Iniciando Loja - SoundPro

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║        SOUNDPRO - LOJA DE AIRPODS                  ║
echo ║        Iniciando Servidor...                       ║
echo ╚════════════════════════════════════════════════════╝
echo.

REM Matar qualquer processo node anterior
taskkill /F /IM node.exe >nul 2>&1

cd /d C:\Users\brand\Desktop\loja\backend

echo 🚀 Iniciando servidor...
echo.
echo 📍 Loja: http://localhost:5000/frontend/index.html
echo 📍 Admin (auto-login): http://localhost:5000/frontend/admin.html
echo.
echo ⏳ Aguarde...
echo.

npm run dev

pause
