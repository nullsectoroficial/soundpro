@echo off
chcp 65001 >nul
title Loja SoundPro - Iniciando

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║        SOUNDPRO - LOJA DE AIRPODS                  ║
echo ║        Iniciando o Servidor...                     ║
echo ╚════════════════════════════════════════════════════╝
echo.

cd /d C:\Users\brand\Desktop\loja\backend

echo 🚀 Iniciando servidor na porta 5000...
echo.
echo 📍 Acesse: http://localhost:5000/frontend/index.html
echo 📍 Admin: http://localhost:5000/frontend/admin.html
echo.
echo ⏳ Aguarde...
echo.

npm run dev

pause
