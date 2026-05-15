#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║         🐾 ConectaPet - Instalação Automática             ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Verificar se pnpm está instalado
if ! command -v pnpm &> /dev/null; then
    echo "📦 Instalando pnpm..."
    npm install -g pnpm
    echo "✅ pnpm instalado!"
    echo ""
fi

echo "📥 Instalando dependências..."
pnpm install

if [ $? -eq 0 ]; then
    echo ""
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║              ✅ Instalação Concluída!                      ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Para rodar o projeto:"
    echo "  pnpm dev"
    echo ""
    echo "Acesse no navegador:"
    echo "  http://localhost:5173"
    echo ""
    echo "🐾 Divirta-se!"
else
    echo ""
    echo "❌ Erro na instalação."
    echo "Tente manualmente: pnpm install"
fi
