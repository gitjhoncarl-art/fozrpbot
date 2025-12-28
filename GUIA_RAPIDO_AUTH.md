# 🚀 Guia Rápido - Sistema de Autenticação

## 🎯 Acesso Rápido

1. **Iniciar o bot com painel web:**

    ```bash
    npm start
    ```

2. **Acessar o painel:**

    - Abra o navegador em: http://localhost:3001
    - Você verá a tela de login

3. **Fazer login:**

    - Usuário: `admin`
    - Senha: `admin123`

4. **Pronto!** Agora você tem acesso ao painel de controle

## 🔧 Configuração Inicial (Primeira Vez)

### 1. Instalar Dependências

```bash
npm install
```

### 2. Configurar Variáveis de Ambiente

Copie o arquivo de exemplo:

```bash
cp .env.example .env
```

Edite o `.env` e adicione:

```env
DISCORD_TOKEN=seu_token_discord
CLIENT_ID=seu_client_id
GUILD_ID=seu_guild_id
WEB_PORT=3001
JWT_SECRET=sua_chave_secreta_aqui
```

**Gerar JWT_SECRET seguro:**

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### 3. Alterar Senha Padrão (RECOMENDADO)

**Gerar hash da nova senha:**

```bash
node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('MinhaS3nh4F0rt3', 10).then(hash => console.log(hash));"
```

**Atualizar em `src/web/auth.js`:**

```javascript
const users = [
    {
        username: "admin",
        passwordHash: "COLE_O_HASH_GERADO_AQUI",
    },
];
```

## 🐳 Docker (Produção)

### Primeira vez:

```bash
# 1. Build da imagem
docker-compose build

# 2. Iniciar container
docker-compose up -d

# 3. Ver logs
docker-compose logs -f
```

### Já configurado:

```bash
# Iniciar
docker-compose up -d

# Parar
docker-compose down

# Reiniciar
docker-compose restart
```

**Acessar:** http://seu-servidor:3001

## 📱 Usando o Painel

### Após fazer login, você pode:

1. **Controlar o Bot:**

    - ▶️ Iniciar
    - ⏹️ Parar
    - 🔄 Reiniciar

2. **Ver Logs em Tempo Real:**

    - Logs do bot aparecem automaticamente
    - Filtrados por nível (info, warning, error)

3. **Editar Configuração:**

    - Aba "config.yml"
    - Edite diretamente no painel
    - Clique em "Salvar"
    - ⚠️ Reinicie o bot para aplicar mudanças

4. **Monitorar Sistema:**
    - CPU
    - RAM
    - Ping do bot

## 🔐 Segurança

### ✅ Boas Práticas

-   ✅ Sempre use HTTPS em produção
-   ✅ Troque as credenciais padrão
-   ✅ Use JWT_SECRET forte (32+ caracteres)
-   ✅ Não compartilhe o arquivo `.env`
-   ✅ Mantenha as dependências atualizadas

### 🔒 Adicionar Novo Administrador

1. **Gerar hash da senha:**

    ```bash
    node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('senha_do_novo_admin', 10).then(hash => console.log(hash));"
    ```

2. **Adicionar em `src/web/auth.js`:**

    ```javascript
    const users = [
        {
            username: "admin",
            passwordHash: "$2a$10$...",
        },
        {
            username: "novo_admin",
            passwordHash: "$2a$10$...", // Hash gerado no passo 1
        },
    ];
    ```

3. **Reiniciar o servidor**

## 🆘 Problemas Comuns

### Não consigo fazer login

**Solução:**

1. Verifique se as credenciais estão corretas (admin / admin123)
2. Verifique os logs do servidor: `docker-compose logs -f`
3. Certifique-se de que o JWT_SECRET está configurado no `.env`

### "Connection refused" no Socket.IO

**Solução:**

1. Verifique se o backend está rodando na porta 3001
2. Verifique o firewall (libere a porta 3001)
3. Em Docker, certifique-se de mapear a porta corretamente

### Token expirado

**Solução:**

-   Faça logout e login novamente
-   Tokens expiram após 7 dias por padrão

### Esqueci minha senha

**Solução:**

1. Gere um novo hash (ver seção "Alterar Senha Padrão")
2. Atualize o arquivo `src/web/auth.js`
3. Reinicie o servidor

## 📚 Documentação Completa

-   [AUTENTICACAO.md](./AUTENTICACAO.md) - Detalhes técnicos do sistema
-   [GUIA_PAINEL.md](./GUIA_PAINEL.md) - Guia completo do painel
-   [DEPLOY_DOCKER.md](./DEPLOY_DOCKER.md) - Deploy em produção

## 💡 Dicas

1. **Desenvolvimento:**

    - Use `npm run dev` para hot-reload
    - Frontend roda na porta 3000
    - Backend na porta 3001

2. **Produção:**

    - Use Docker Compose
    - Configure reverse proxy (nginx/caddy)
    - Ative SSL/TLS (Let's Encrypt)

3. **Manutenção:**
    - Faça backup do arquivo `config.yml`
    - Faça backup da pasta `data/` (banco de dados)
    - Monitore os logs regularmente

## 🎉 Pronto!

Agora você tem um painel de controle seguro e funcional para seu bot Discord!

Se tiver dúvidas, consulte a documentação completa ou abra uma issue no GitHub.
