#!/bin/bash

echo "🐳 FOZ RP Bot - Deploy Docker"
echo "================================"
echo ""

# Verificar se Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker não está instalado!"
    echo "Instale em: https://docs.docker.com/get-docker/"
    exit 1
fi

# Verificar se docker-compose está instalado
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose não está instalado!"
    echo "Instale em: https://docs.docker.com/compose/install/"
    exit 1
fi

# Verificar se .env existe
if [ ! -f ".env" ]; then
    echo "⚠️  Arquivo .env não encontrado!"
    echo ""
    echo "Criando .env de exemplo..."
    cp .env.example .env
    echo ""
    echo "❗ IMPORTANTE: Configure o DISCORD_TOKEN no arquivo .env antes de continuar!"
    echo ""
    read -p "Pressione ENTER depois de configurar o .env..."
fi

echo "📦 Construindo imagem Docker..."
docker-compose build

if [ $? -ne 0 ]; then
    echo "❌ Erro ao construir imagem!"
    exit 1
fi

echo ""
echo "✅ Imagem construída com sucesso!"
echo ""
echo "🚀 Iniciando container..."
docker-compose up -d

if [ $? -ne 0 ]; then
    echo "❌ Erro ao iniciar container!"
    exit 1
fi

echo ""
echo "✅ Container iniciado!"
echo ""
echo "📊 Status:"
docker-compose ps

echo ""
echo "🎉 Deploy concluído!"
echo ""
echo "🌐 Painel disponível em: http://localhost:3001"
echo ""
echo "📝 Comandos úteis:"
echo "  - Ver logs:      docker-compose logs -f"
echo "  - Parar:         docker-compose stop"
echo "  - Reiniciar:     docker-compose restart"
echo "  - Remover:       docker-compose down"
echo ""
