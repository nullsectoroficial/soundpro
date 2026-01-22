@echo off
chcp 65001 >nul
title Script de Teste - Loja
color 0A

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║         SCRIPT DE TESTE DA API - LOJA              ║
echo ╚════════════════════════════════════════════════════╝
echo.

REM Variáveis
set API_URL=http://localhost:5000/api
set EMAIL=teste@email.com
set SENHA=senha123
set NOME=Usuário Teste

echo 1️⃣  Testando Registro...
curl -X POST %API_URL%/auth/register ^
  -H "Content-Type: application/json" ^
  -d {\"name\":\"%NOME%\",\"email\":\"%EMAIL%\",\"password\":\"%SENHA%\"}

echo.
echo 2️⃣  Testando Login...
curl -X POST %API_URL%/auth/login ^
  -H "Content-Type: application/json" ^
  -d {\"email\":\"%EMAIL%\",\"password\":\"%SENHA%\"}

echo.
echo 3️⃣  Listando Produtos...
curl -X GET %API_URL%/products

echo.
echo 4️⃣  Criando Produto...
curl -X POST %API_URL%/products ^
  -H "Content-Type: application/json" ^
  -d {\"name\":\"Notebook\",\"description\":\"Notebook Gamer\",\"price\":3500,\"stock\":5,\"category\":\"Eletrônicos\"}

echo.
echo ✅ Testes concluídos!
echo.

pause
