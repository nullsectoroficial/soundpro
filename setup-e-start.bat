@echo off
chcp 65001 >nul
title Configurando Loja SoundPro

echo ╔════════════════════════════════════════════════════╗
echo ║    CONFIGURANDO LOJA SOUNDPRO                      ║
echo ║    Aguardando instalação de Node.js...             ║
echo ╚════════════════════════════════════════════════════╝
echo.

REM Aguardar Node.js ser instalado
timeout /t 30 /nobreak

REM Atualizar PATH
setlocal enabledelayedexpansion
set "PATH=C:\Program Files\nodejs;!PATH!"

echo.
echo 📦 Instalando dependências do backend...
echo.
cd /d C:\Users\brand\Desktop\loja\backend
call npm install

echo.
echo ✅ Dependências instaladas!
echo.
echo 🚀 Iniciando servidor...
echo.
echo 📍 Loja: http://localhost:5000/frontend/index.html
echo 📍 Admin: http://localhost:5000/frontend/admin.html
echo 📍 Credenciais: admin@soundpro.com.br / Admin@123456
echo.

call npm run dev

pause
