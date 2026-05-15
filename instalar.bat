@echo off
echo ========================================================
echo      🐾 ConectaPet - Instalacao Automatica
echo ========================================================
echo.

where pnpm >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Instalando pnpm...
    npm install -g pnpm
    echo pnpm instalado!
    echo.
)

echo Instalando dependencias...
pnpm install

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================================
    echo              Instalacao Concluida!
    echo ========================================================
    echo.
    echo Para rodar o projeto:
    echo   pnpm dev
    echo.
    echo Acesse no navegador:
    echo   http://localhost:5173
    echo.
    echo Divirta-se!
) else (
    echo.
    echo Erro na instalacao.
    echo Tente manualmente: pnpm install
)

pause
