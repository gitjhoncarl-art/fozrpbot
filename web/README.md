# 🎮 Painel de Controle FOZ RP Bot

Painel web para gerenciar e controlar o bot Discord FOZ RP.

## 📋 Funcionalidades

-   ✅ **Iniciar/Parar/Reiniciar** o bot em tempo real
-   📊 **Monitoramento** de métricas (CPU, RAM, Ping)
-   📝 **Editor de config.yml** com salvamento em tempo real
-   📟 **Console** com logs do bot ao vivo
-   🔄 **Comunicação em tempo real** via Socket.IO
-   📱 **Responsivo** para desktop e mobile

## 🚀 Instalação

### 1. Instalar dependências do backend

```bash
npm install
```

### 2. Instalar dependências do frontend

```bash
npm run panel:install
```

## 🎯 Como Usar

### Modo Desenvolvimento

Você precisa rodar **dois comandos** em terminais separados:

#### Terminal 1: Servidor Backend

```bash
npm run web:dev
```

O servidor backend rodará em `http://localhost:3001`

#### Terminal 2: Frontend React

```bash
npm run panel:dev
```

O painel web estará disponível em `http://localhost:3000`

### Modo Produção

#### 1. Build do frontend

```bash
npm run panel:build
```

#### 2. Iniciar servidor

```bash
npm run web
```

O painel estará disponível em `http://localhost:3001`

## 🛠️ Configuração

Adicione a porta do servidor web no seu arquivo `.env`:

```env
DISCORD_TOKEN=seu_token_aqui
WEB_PORT=3001
```

## 📂 Estrutura

```
FozBotREMAP/
├── src/
│   ├── web/
│   │   └── server.js          # Servidor Express + Socket.IO
│   ├── index.js               # Bot Discord (modificado para permitir controle)
│   └── ...
├── web/                       # Frontend React
│   ├── src/
│   │   ├── App.jsx           # Componente principal do painel
│   │   └── main.jsx
│   ├── package.json
│   └── vite.config.js
├── config.yml                 # Configuração do bot (editável pelo painel)
└── package.json
```

## 🔌 API Endpoints

### REST API

-   `GET /api/status` - Status e métricas do bot
-   `GET /api/config` - Conteúdo do config.yml
-   `POST /api/config` - Salvar config.yml

### Socket.IO Events

#### Cliente → Servidor

-   `bot-start` - Iniciar o bot
-   `bot-stop` - Parar o bot
-   `bot-restart` - Reiniciar o bot
-   `save-config` - Salvar configuração
-   `get-status` - Solicitar status atual
-   `get-config` - Solicitar configuração

#### Servidor → Cliente

-   `bot-status` - Status do bot (online/offline/starting/stopping)
-   `bot-log` - Logs do bot em tempo real
-   `bot-metrics` - Métricas do sistema (CPU, RAM, Ping)
-   `config-loaded` - Conteúdo do config.yml

## 🎨 Interface

### Console

-   Botões de controle (Iniciar, Reiniciar, Parar)
-   Terminal com logs em tempo real
-   Métricas do sistema

### Editor config.yml

-   Edição em tempo real
-   Contador de caracteres
-   Botões para copiar e salvar
-   Validação automática (futura feature)

## 🔒 Segurança

⚠️ **IMPORTANTE**: Este painel não possui autenticação. Recomendações:

1. Use apenas em ambiente local ou rede confiável
2. Considere adicionar autenticação (JWT, OAuth, etc.)
3. Use HTTPS em produção
4. Configure firewall para limitar acesso à porta

## 🐛 Troubleshooting

### Bot não inicia pelo painel

-   Verifique se o `DISCORD_TOKEN` está correto no `.env`
-   Confira os logs no console do backend
-   Certifique-se de que não há outro processo do bot rodando

### Painel não conecta ao backend

-   Verifique se o servidor backend está rodando
-   Confirme que as portas 3000 e 3001 estão disponíveis
-   Veja o console do navegador para erros

### Config.yml não salva

-   Verifique permissões de escrita no arquivo
-   Confirme que o caminho do arquivo está correto
-   Veja os logs do servidor backend

## 📝 Próximas Features

-   [ ] Autenticação de usuários
-   [ ] Validação de YAML antes de salvar
-   [ ] Histórico de logs
-   [ ] Backup automático de configurações
-   [ ] Dashboard com estatísticas de tickets
-   [ ] Notificações push

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se livre para abrir issues ou pull requests.

## 📄 Licença

MIT
