#!/bin/bash

echo "🚀 Iniciando Painel de Controle FOZ RP Bot..."
echo ""

# Verificar se as dependências estão instaladas
if [ ! -d "node_modules" ]; then
    echo "📦 Instalando dependências do backend..."
    npm install
fi

if [ ! -d "web/node_modules" ]; then
    echo "📦 Instalando dependências do frontend..."
    cd web && npm install && cd ..
fi

# Verificar se .env existe
if [ ! -f ".env" ]; then
    echo "⚠️  Arquivo .env não encontrado!"
    echo "Criando .env de exemplo..."
    echo "DISCORD_TOKEN=seu_token_aqui" > .env
    echo "WEB_PORT=3001" >> .env
    echo ""
    echo "❗ Configure o DISCORD_TOKEN no arquivo .env antes de iniciar o bot!"
    echo ""
fi

echo "✅ Tudo pronto!"
echo ""
echo "Para iniciar o painel em modo desenvolvimento:"
echo "  Terminal 1: npm run web:dev"
echo "  Terminal 2: npm run panel:dev"
echo ""
echo "Para produção:"
echo "  1. npm run panel:build"
echo "  2. npm run web"
echo ""
