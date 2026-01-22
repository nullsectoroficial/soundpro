@echo off
echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║    DEPLOY SOUNDPRO - GITHUB + RAILWAY                 ║
echo ║    Coloque seu server online em minutos!              ║
echo ╚════════════════════════════════════════════════════════╝
echo.

REM Verificar se Git está instalado
where git >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Git não está instalado!
    echo Baixe em: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo ✅ Git encontrado
echo.

REM Inicializar repositório Git
if not exist .git (
    echo 📁 Inicializando repositório Git...
    call git init
    call git config user.name "SoundPro Deploy"
    call git config user.email "deploy@soundpro.com"
    echo ✅ Repositório Git criado
) else (
    echo ✅ Repositório Git já existe
)

echo.
echo 📦 Adicionando arquivos ao Git...
call git add .
call git commit -m "SoundPro - Deploy automatico"

echo.
echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║          PRÓXIMOS PASSOS:                              ║
echo ╚════════════════════════════════════════════════════════╝
echo.
echo 1️⃣  Crie conta GRÁTIS no GitHub:
echo    https://github.com/signup
echo.
echo 2️⃣  Crie um novo repositório chamado: soundpro
echo.
echo 3️⃣  Execute este comando (copie e cole no terminal):
echo.
echo    git remote add origin https://github.com/SEU_USUARIO/soundpro.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 4️⃣  Vá em https://railway.app
echo    - Clique "New Project"
echo    - Selecione "Deploy from GitHub"
echo    - Autorize e selecione "soundpro"
echo.
echo 5️⃣  Railway vai fazer o deploy automaticamente!
echo    Sua URL será gerada em ~2 minutos
echo.
echo 6️⃣  Para fazer atualizações:
echo    - Edita os arquivos
echo    - Faz: git add . && git commit -m "atualizacao" && git push
echo    - Railway auto-atualiza!
echo.
pause
