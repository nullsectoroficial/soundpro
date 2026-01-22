@echo off
chcp 65001 >nul
title Instalar MongoDB

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║        INSTALAR MONGODB LOCALMENTE                 ║
echo ╚════════════════════════════════════════════════════╝
echo.

echo 🟦 Instalando MongoDB via Chocolatey...
choco install mongodb-community -y

echo.
echo ✅ MongoDB instalado!
echo.
echo 🚀 Iniciando MongoDB...
net start MongoDB

echo.
echo ✅ MongoDB está rodando na porta 27017
echo.
pause
