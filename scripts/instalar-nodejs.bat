@echo off
chcp 65001 >nul
title Instalando Node.js

echo ╔════════════════════════════════════════════════════╗
echo ║       INSTALANDO NODE.JS                           ║
echo ╚════════════════════════════════════════════════════╝
echo.

REM Verificar se Node.js já está instalado
where node >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✓ Node.js já está instalado!
    node --version
    npm --version
    goto end
)

REM Tentar via Chocolatey
echo Tentando instalar via Chocolatey...
powershell -Command "& 'C:\ProgramData\chocolatey\bin\choco.exe' install nodejs-lts -y" 2>nul
if %ERRORLEVEL% EQU 0 (
    echo ✓ Node.js instalado com sucesso!
    goto end
)

REM Se Chocolatey não funcionar, fazer download direto
echo Baixando Node.js diretamente...
powershell -Command "
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
\$url = 'https://nodejs.org/dist/v20.11.0/node-v20.11.0-x64.msi'
\$output = 'C:\temp\node-installer.msi'
New-Item -ItemType Directory -Path 'C:\temp' -Force | Out-Null
Write-Host 'Baixando Node.js...'
(New-Object System.Net.WebClient).DownloadFile(\$url, \$output)
Write-Host 'Instalando...'
cmd /c msiexec /i \$output /quiet /norestart
" 2>nul

:end
echo.
echo Aguarde 30 segundos e abra um novo terminal...
echo.
pause
