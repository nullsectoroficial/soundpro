@echo off
chcp 65001 >nul
title Loja - Reiniciar

cd /d C:\Users\brand\Desktop\loja\backend

echo Reiniciando servidor...
npm run dev

pause
