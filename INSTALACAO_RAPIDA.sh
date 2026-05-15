#!/bin/bash

# Script de instalação rápida do ConectaPet
# Execute: bash INSTALACAO_RAPIDA.sh

echo "🐾 ConectaPet - Instalação Rápida"
echo "=================================="
echo ""

# Verificar se pnpm está instalado
if ! command -v pnpm &> /dev/null; then
    echo "❌ pnpm não encontrado. Instalando..."
    npm install -g pnpm
fi

# Criar projeto
echo "📦 Criando projeto..."
pnpm create vite@latest conectapet --template react-ts

cd conectapet

# Instalar dependências principais
echo "📥 Instalando dependências..."
pnpm add react-router@7.13.0 lucide-react@0.487.0 recharts@2.15.2 clsx@2.1.1 tailwind-merge@3.2.0

# Instalar dev dependencies
echo "🛠️  Instalando dependências de desenvolvimento..."
pnpm add -D tailwindcss@4.1.12 @tailwindcss/vite@4.1.12

echo ""
echo "✅ Instalação concluída!"
echo ""
echo "Próximos passos:"
echo "1. cd conectapet"
echo "2. Copie todos os arquivos do projeto (src/, vite.config.ts, etc)"
echo "3. pnpm dev"
echo ""
echo "🚀 Projeto estará em: http://localhost:5173"
