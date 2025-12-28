# 🔐 Sistema de Autenticação

O painel de controle do FOZ RP agora possui um sistema de autenticação completo para proteger o acesso aos controles administrativos do bot.

## 📋 Visão Geral

-   **Tecnologia**: JWT (JSON Web Tokens) + bcryptjs
-   **Validade do Token**: 7 dias
-   **Método de Armazenamento**: HTTP-Only Cookies (seguro contra XSS)
-   **Proteção**: Todas as rotas e conexões Socket.IO são autenticadas

## 🔑 Credenciais Padrão

```
Usuário: admin
Senha: admin123
```

⚠️ **IMPORTANTE**: Altere estas credenciais em produção!

## 🛠️ Como Alterar Credenciais

### 1. Gerar Hash da Nova Senha

Execute o seguinte comando Node.js:

```bash
node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('sua_nova_senha', 10).then(hash => console.log(hash));"
```

### 2. Atualizar o Arquivo auth.js

Edite o arquivo `src/web/auth.js` e substitua o hash no array `users`:

```javascript
const users = [
    {
        username: "admin",
        passwordHash: "SEU_NOVO_HASH_AQUI",
    },
];
```

### 3. Adicionar Múltiplos Usuários

Você pode adicionar mais administradores ao array:

```javascript
const users = [
    {
        username: "admin",
        passwordHash: "$2a$10$...",
    },
    {
        username: "fulano",
        passwordHash: "$2a$10$...",
    },
];
```

## 🔒 Configuração de Segurança

### JWT Secret

A chave secreta JWT está definida no arquivo `.env`:

```env
JWT_SECRET=fozbot-secret-key-change-in-production
```

**Para gerar uma chave forte:**

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

Cole a chave gerada no seu arquivo `.env`.

## 🏗️ Arquitetura do Sistema

### Backend (src/web/server.js)

**Rotas Públicas:**

-   `POST /api/login` - Autenticação de usuários
-   `POST /api/logout` - Encerramento de sessão

**Rotas Protegidas:**

-   `GET /api/me` - Informações do usuário atual
-   Todas as operações do bot (protegidas via Socket.IO)

**Socket.IO:**

-   Middleware de autenticação (`socketAuthMiddleware`)
-   Verifica token JWT em cada conexão
-   Desconecta automaticamente conexões não autenticadas

### Frontend (web/src/)

**Login.jsx:**

-   Interface de login moderna
-   Validação de credenciais
-   Feedback visual de erros
-   Armazenamento de token

**App.jsx:**

-   Verificação de autenticação ao carregar
-   Proteção de rotas
-   Botão de logout
-   Reconexão automática com autenticação

## 🔄 Fluxo de Autenticação

```
1. Usuário acessa o painel
   ↓
2. Verifica se há token válido
   ↓
   Sim → Conecta ao painel
   Não → Exibe tela de login
   ↓
3. Usuário faz login
   ↓
4. Backend valida credenciais com bcrypt
   ↓
5. Backend gera token JWT (7 dias)
   ↓
6. Token é salvo em cookie HTTP-Only
   ↓
7. Frontend conecta ao Socket.IO com token
   ↓
8. Backend valida token em cada requisição
   ↓
9. Painel liberado para uso
```

## 🛡️ Recursos de Segurança

### ✅ Implementados

-   ✅ Senhas hasheadas com bcrypt (salt rounds: 10)
-   ✅ Tokens JWT com expiração (7 dias)
-   ✅ HTTP-Only Cookies (proteção contra XSS)
-   ✅ SameSite Cookie Policy (proteção contra CSRF)
-   ✅ Verificação de token em todas as requisições
-   ✅ Middleware de autenticação para Socket.IO
-   ✅ Logout seguro (limpeza de cookies)
-   ✅ Reconexão automática após perda de conexão

### 🔐 Boas Práticas

1. **Em Produção:**

    - Use HTTPS (SSL/TLS)
    - Gere JWT_SECRET forte (32+ bytes)
    - Altere credenciais padrão
    - Configure `secure: true` nos cookies

2. **Manutenção:**

    - Revise logs de acesso regularmente
    - Atualize dependências de segurança
    - Monitore tentativas de login falhadas

3. **Expansão Futura:**
    - Considere adicionar 2FA (autenticação de dois fatores)
    - Implemente rate limiting para login
    - Adicione log de auditoria
    - Crie sistema de permissões por usuário

## 📝 Exemplo de Uso

### Fazer Login via API

```bash
curl -X POST http://localhost:3001/api/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}' \
  -c cookies.txt
```

### Verificar Autenticação

```bash
curl http://localhost:3001/api/me \
  -b cookies.txt
```

### Fazer Logout

```bash
curl -X POST http://localhost:3001/api/logout \
  -b cookies.txt
```

## 🐛 Troubleshooting

### "Autenticação inválida" no Socket.IO

**Causa**: Token expirado ou inválido

**Solução**: Faça logout e login novamente

### Cookies não sendo salvos

**Causa**: Configuração de SameSite/Secure

**Solução**: Em desenvolvimento, certifique-se de acessar via `http://localhost`. Em produção, use HTTPS.

### "Cannot read property 'username' of undefined"

**Causa**: Middleware de autenticação não aplicado

**Solução**: Verifique se o middleware está configurado nas rotas corretas

## 📚 Referências

-   [JWT.io](https://jwt.io/) - Documentação JSON Web Tokens
-   [bcryptjs](https://github.com/dcodeIO/bcrypt.js) - Biblioteca de hash de senhas
-   [OWASP](https://owasp.org/) - Boas práticas de segurança web
