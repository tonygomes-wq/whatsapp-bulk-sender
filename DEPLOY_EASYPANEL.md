# 🚀 Deploy no EasyPanel - Guia Completo

## 🎯 Vantagens do EasyPanel

✅ Suporta Node.js nativamente  
✅ Interface visual simples  
✅ Deploy com Docker  
✅ Gerenciamento de variáveis de ambiente  
✅ SSL automático  
✅ Logs em tempo real  
✅ **Tudo em um só lugar!**  

---

## 📦 Opção 1: Deploy Direto (Recomendado)

Deploy da aplicação completa (Frontend + Backend juntos).

### Passo 1: Preparar o Projeto

#### 1.1 - Criar arquivo de configuração do EasyPanel

Crie `easypanel.json` na raiz:

```json
{
  "name": "whatsapp-bulk-sender",
  "services": [
    {
      "type": "app",
      "data": {
        "projectName": "whatsapp-bulk-sender",
        "serviceName": "app",
        "source": {
          "type": "github",
          "repo": "seu-usuario/seu-repo",
          "branch": "main"
        },
        "build": {
          "type": "nixpacks"
        },
        "deploy": {
          "command": "npm start",
          "port": 3001
        },
        "env": [
          "DB_HOST=162.241.3.9",
          "DB_USER=wats",
          "DB_PASSWORD=5mmI?\\$lc;TW<hI7e1N+gI,w6N>",
          "DB_NAME=faceso56_wats",
          "DB_PORT=3306",
          "JWT_SECRET=seu_secret_super_seguro",
          "NODE_ENV=production",
          "EVOLUTION_API_URL=sua_url",
          "EVOLUTION_API_KEY=sua_chave"
        ],
        "domains": [
          {
            "host": "whatsapp.seudominio.com",
            "https": true
          }
        ]
      }
    }
  ]
}
```

#### 1.2 - Atualizar package.json

Adicione script de build completo:

```json
{
  "scripts": {
    "dev": "concurrently \"npm run server\" \"npm run client\"",
    "server": "nodemon server/index.js",
    "client": "cd client && npm run dev",
    "build": "cd client && npm install && npm run build",
    "start": "node server/index.js",
    "install-all": "npm install && cd client && npm install",
    "create-admin": "node scripts/create-admin.js",
    "generate-password": "node scripts/generate-password.js"
  }
}
```

### Passo 2: Deploy no EasyPanel

#### Via Interface Web:

1. **Acesse seu EasyPanel**
   - URL: `http://seu-servidor:3000` (ou sua URL)

2. **Criar Novo Projeto**
   - Clique em "Create Project"
   - Nome: `whatsapp-bulk-sender`

3. **Adicionar Serviço**
   - Clique em "Add Service"
   - Escolha "App"

4. **Configurar Source**
   - **Opção A - GitHub:**
     - Conecte seu repositório GitHub
     - Selecione o repositório
     - Branch: `main`
   
   - **Opção B - Git URL:**
     - Cole a URL do seu repositório
     - Branch: `main`

5. **Configurar Build**
   - Build Type: `Nixpacks` (automático)
   - Ou escolha `Dockerfile` se criar um

6. **Configurar Deploy**
   - Start Command: `npm start`
   - Port: `3001`

7. **Adicionar Variáveis de Ambiente**
   ```
   DB_HOST=162.241.3.9
   DB_USER=wats
   DB_PASSWORD=5mmI?\$lc;TW<hI7e1N+gI,w6N>
   DB_NAME=faceso56_wats
   DB_PORT=3306
   JWT_SECRET=seu_secret_super_seguro_123456
   NODE_ENV=production
   EVOLUTION_API_URL=sua_url
   EVOLUTION_API_KEY=sua_chave
   ```

8. **Configurar Domínio**
   - Adicione domínio: `whatsapp.seudominio.com`
   - Habilite HTTPS (SSL automático)

9. **Deploy**
   - Clique em "Deploy"
   - Aguarde o build e deploy

---

## 📦 Opção 2: Deploy com Docker Compose

Mais controle e isolamento.

### Passo 1: Criar Dockerfile

Crie `Dockerfile` na raiz:

```dockerfile
# Build stage para o frontend
FROM node:18-alpine AS frontend-build

WORKDIR /app/client
COPY client/package*.json ./
RUN npm ci
COPY client/ ./
RUN npm run build

# Stage final
FROM node:18-alpine

WORKDIR /app

# Copiar package.json do backend
COPY package*.json ./
RUN npm ci --only=production

# Copiar código do backend
COPY server/ ./server/
COPY scripts/ ./scripts/

# Copiar build do frontend
COPY --from=frontend-build /app/client/dist ./client/dist

# Criar diretório de uploads
RUN mkdir -p uploads

# Expor porta
EXPOSE 3001

# Variável de ambiente
ENV NODE_ENV=production

# Comando de inicialização
CMD ["node", "server/index.js"]
```

### Passo 2: Criar docker-compose.yml

```yaml
version: '3.8'

services:
  app:
    build: .
    container_name: whatsapp-bulk-sender
    restart: unless-stopped
    ports:
      - "3001:3001"
    environment:
      - NODE_ENV=production
      - DB_HOST=162.241.3.9
      - DB_USER=wats
      - DB_PASSWORD=5mmI?\$lc;TW<hI7e1N+gI,w6N>
      - DB_NAME=faceso56_wats
      - DB_PORT=3306
      - JWT_SECRET=seu_secret_super_seguro_123456
      - EVOLUTION_API_URL=sua_url
      - EVOLUTION_API_KEY=sua_chave
    volumes:
      - ./uploads:/app/uploads
    networks:
      - whatsapp-network

networks:
  whatsapp-network:
    driver: bridge
```

### Passo 3: Deploy no EasyPanel

1. **Criar Novo Projeto**
   - Nome: `whatsapp-bulk-sender`

2. **Adicionar Serviço**
   - Tipo: "Docker Compose"

3. **Configurar**
   - Cole o conteúdo do `docker-compose.yml`
   - Ou aponte para o repositório

4. **Deploy**
   - EasyPanel fará build e deploy automático

---

## 📦 Opção 3: Deploy com MySQL Local

Se quiser hospedar o MySQL também no EasyPanel.

### docker-compose.yml Completo:

```yaml
version: '3.8'

services:
  mysql:
    image: mysql:8.0
    container_name: whatsapp-mysql
    restart: unless-stopped
    environment:
      MYSQL_ROOT_PASSWORD: root_password_seguro
      MYSQL_DATABASE: whatsapp_bulk_sender
      MYSQL_USER: whatsapp_user
      MYSQL_PASSWORD: senha_segura_123
    volumes:
      - mysql_data:/var/lib/mysql
      - ./database/schema.sql:/docker-entrypoint-initdb.d/schema.sql
    ports:
      - "3306:3306"
    networks:
      - whatsapp-network

  app:
    build: .
    container_name: whatsapp-bulk-sender
    restart: unless-stopped
    depends_on:
      - mysql
    ports:
      - "3001:3001"
    environment:
      - NODE_ENV=production
      - DB_HOST=mysql
      - DB_USER=whatsapp_user
      - DB_PASSWORD=senha_segura_123
      - DB_NAME=whatsapp_bulk_sender
      - DB_PORT=3306
      - JWT_SECRET=seu_secret_super_seguro_123456
      - EVOLUTION_API_URL=sua_url
      - EVOLUTION_API_KEY=sua_chave
    volumes:
      - ./uploads:/app/uploads
    networks:
      - whatsapp-network

volumes:
  mysql_data:

networks:
  whatsapp-network:
    driver: bridge
```

---

## 🔧 Configurações Adicionais

### 1. Criar .dockerignore

```
node_modules
client/node_modules
.git
.env
.env.*
npm-debug.log
.DS_Store
uploads/*
!uploads/.gitkeep
```

### 2. Atualizar .gitignore

```
node_modules
client/node_modules
.env
.env.local
uploads/*
!uploads/.gitkeep
dist
build
```

### 3. Criar script de inicialização

Crie `scripts/init-db.sh`:

```bash
#!/bin/bash
echo "Aguardando MySQL iniciar..."
sleep 10

echo "Criando usuário admin..."
npm run create-admin

echo "Inicialização completa!"
```

---

## 🚀 Deploy Passo a Passo (Recomendado)

### Método 1: Via GitHub + EasyPanel

1. **Subir código para GitHub**
   ```bash
   git init
   git add .
   git commit -m "Deploy inicial"
   git remote add origin https://github.com/seu-usuario/whatsapp-bulk-sender.git
   git push -u origin main
   ```

2. **No EasyPanel:**
   - Create Project → `whatsapp-bulk-sender`
   - Add Service → App
   - Source: GitHub → Selecione seu repo
   - Build: Nixpacks (automático)
   - Start Command: `npm start`
   - Port: `3001`
   - Adicione variáveis de ambiente
   - Deploy!

### Método 2: Via Docker Compose

1. **Fazer upload dos arquivos**
   - Via SFTP/SCP para seu servidor
   - Ou clone do GitHub

2. **No servidor:**
   ```bash
   cd /caminho/do/projeto
   docker-compose up -d
   ```

3. **No EasyPanel:**
   - Adicione o serviço apontando para o docker-compose.yml
   - Ou gerencie via CLI

---

## 🌐 Configurar Domínio

### No EasyPanel:

1. **Adicionar Domínio**
   - Vá em Settings do serviço
   - Domains → Add Domain
   - Digite: `whatsapp.seudominio.com`
   - Habilite HTTPS (Let's Encrypt automático)

2. **Configurar DNS**
   - No seu provedor de domínio:
   - Adicione registro A:
     ```
     whatsapp.seudominio.com → IP_DO_SEU_SERVIDOR
     ```

---

## 📊 Monitoramento

### Logs em Tempo Real:

No EasyPanel:
- Vá no serviço
- Clique em "Logs"
- Veja logs em tempo real

### Via CLI:

```bash
docker logs -f whatsapp-bulk-sender
```

---

## 🔄 Atualizar Aplicação

### Via EasyPanel:

1. Faça push no GitHub
2. No EasyPanel, clique em "Redeploy"
3. Aguarde o build

### Via Docker Compose:

```bash
git pull
docker-compose down
docker-compose up -d --build
```

---

## ✅ Checklist de Deploy

- [ ] Dockerfile criado
- [ ] docker-compose.yml criado (se usar)
- [ ] .dockerignore criado
- [ ] Código no GitHub (se usar)
- [ ] Projeto criado no EasyPanel
- [ ] Variáveis de ambiente configuradas
- [ ] Domínio configurado
- [ ] DNS apontando para servidor
- [ ] Deploy realizado
- [ ] Tabelas criadas no banco
- [ ] Usuário admin criado
- [ ] Teste de login funcionando

---

## 🐛 Troubleshooting

### Build falha
- Verifique logs no EasyPanel
- Confirme que `package.json` está correto
- Teste build local: `docker build -t test .`

### Não conecta no MySQL
- Verifique variáveis de ambiente
- Confirme que IP está liberado
- Teste conexão: `telnet 162.241.3.9 3306`

### Página em branco
- Verifique se o build do frontend foi feito
- Confirme que `client/dist` existe
- Veja logs do servidor

### Erro 502 Bad Gateway
- Serviço não está rodando
- Porta incorreta
- Verifique logs

---

## 💡 Dicas

1. **Use variáveis de ambiente** no EasyPanel em vez de hardcode
2. **Habilite auto-deploy** para atualizar automaticamente do GitHub
3. **Configure backups** do banco de dados
4. **Use volumes** para persistir uploads
5. **Monitore recursos** (CPU, RAM) no EasyPanel

---

## 📞 Próximos Passos

1. Escolha o método de deploy (GitHub ou Docker Compose)
2. Crie os arquivos necessários (Dockerfile, etc)
3. Configure no EasyPanel
4. Deploy!
5. Configure domínio
6. Teste tudo

---

**Qual método você prefere? Posso criar os arquivos específicos para você!**
