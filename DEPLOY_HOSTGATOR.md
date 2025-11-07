# 🚀 Deploy na HostGator - Guia Completo

## 📋 Pré-requisitos

Antes de começar, você precisa:

✅ Conta HostGator ativa  
✅ Acesso ao cPanel  
✅ Banco de dados MySQL já criado (`faceso56_wats`)  
✅ Node.js instalado no servidor (verificar com suporte)  

## ⚠️ IMPORTANTE: Limitações da HostGator

A HostGator compartilhada **NÃO suporta aplicações Node.js** diretamente. Você tem 3 opções:

### Opção 1: VPS ou Servidor Dedicado (Recomendado)
- Upgrade para VPS ou Dedicado
- Suporte completo a Node.js
- Melhor performance

### Opção 2: Hospedagem Especializada em Node.js
- **Heroku** (gratuito/pago)
- **Vercel** (gratuito para projetos pequenos)
- **Railway** (gratuito/pago)
- **DigitalOcean** (pago, $5/mês)
- **AWS EC2** (pago)

### Opção 3: Separar Frontend e Backend
- Frontend (React) na HostGator
- Backend (Node.js) em outro servidor

## 🎯 Solução Recomendada: Separar Frontend e Backend

Vou mostrar como fazer isso:

---

## 📦 PARTE 1: Preparar o Projeto

### 1. Instalar dependências do frontend

```bash
cd client
npm install
```

### 2. Configurar URL da API

Edite `client/src/lib/api.js`:

```javascript
import axios from 'axios';

const api = axios.create({
  // Altere para a URL do seu backend
  baseURL: 'https://seu-backend.herokuapp.com/api',
  // OU se hospedar backend em VPS:
  // baseURL: 'https://api.seudominio.com/api',
});

// ... resto do código
```

### 3. Build do frontend

```bash
cd client
npm run build
```

Isso criará a pasta `client/dist` com os arquivos estáticos.

---

## 🌐 PARTE 2: Deploy do Frontend na HostGator

### Passo 1: Acessar cPanel

1. Acesse: https://seudominio.com:2083
2. Login com suas credenciais

### Passo 2: Gerenciador de Arquivos

1. No cPanel, clique em **"Gerenciador de Arquivos"**
2. Navegue até `public_html` (ou pasta do seu domínio)
3. Delete arquivos padrão (index.html, etc)

### Passo 3: Upload dos Arquivos

**Opção A - Via Gerenciador de Arquivos:**
1. Clique em "Upload"
2. Selecione TODOS os arquivos da pasta `client/dist`
3. Aguarde o upload
4. Extraia se necessário

**Opção B - Via FTP (Recomendado):**
1. Use FileZilla ou WinSCP
2. Conecte via FTP:
   - Host: ftp.seudominio.com
   - Usuário: seu usuário cPanel
   - Senha: sua senha cPanel
   - Porta: 21
3. Navegue até `public_html`
4. Arraste todos os arquivos de `client/dist` para lá

### Passo 4: Configurar .htaccess

Crie um arquivo `.htaccess` em `public_html`:

```apache
<IfModule mod_rewrite.c>
  RewriteEngine On
  RewriteBase /
  RewriteRule ^index\.html$ - [L]
  RewriteCond %{REQUEST_FILENAME} !-f
  RewriteCond %{REQUEST_FILENAME} !-d
  RewriteRule . /index.html [L]
</IfModule>

# Habilitar compressão
<IfModule mod_deflate.c>
  AddOutputFilterByType DEFLATE text/html text/plain text/xml text/css text/javascript application/javascript
</IfModule>

# Cache
<IfModule mod_expires.c>
  ExpiresActive On
  ExpiresByType image/jpg "access plus 1 year"
  ExpiresByType image/jpeg "access plus 1 year"
  ExpiresByType image/gif "access plus 1 year"
  ExpiresByType image/png "access plus 1 year"
  ExpiresByType text/css "access plus 1 month"
  ExpiresByType application/javascript "access plus 1 month"
</IfModule>
```

---

## 🖥️ PARTE 3: Deploy do Backend

Como a HostGator compartilhada não suporta Node.js, você precisa hospedar o backend em outro lugar.

### Opção A: Heroku (Gratuito/Pago)

#### 1. Criar conta no Heroku
- Acesse: https://heroku.com
- Crie uma conta gratuita

#### 2. Instalar Heroku CLI

**Windows:**
- Baixe: https://devcenter.heroku.com/articles/heroku-cli
- Instale o executável

#### 3. Preparar o projeto

Crie `Procfile` na raiz do projeto:
```
web: node server/index.js
```

Edite `server/index.js` para usar a porta do Heroku:
```javascript
const PORT = process.env.PORT || 3001;
```

#### 4. Deploy no Heroku

```bash
# Login no Heroku
heroku login

# Criar app
heroku create seu-app-whatsapp

# Configurar variáveis de ambiente
heroku config:set DB_HOST=162.241.3.9
heroku config:set DB_USER=wats
heroku config:set DB_PASSWORD="5mmI?\$lc;TW<hI7e1N+gI,w6N>"
heroku config:set DB_NAME=faceso56_wats
heroku config:set DB_PORT=3306
heroku config:set JWT_SECRET=seu_secret_super_seguro_aqui
heroku config:set EVOLUTION_API_URL=sua_url
heroku config:set EVOLUTION_API_KEY=sua_chave

# Deploy
git init
git add .
git commit -m "Deploy inicial"
git push heroku main
```

Sua API estará em: `https://seu-app-whatsapp.herokuapp.com`

### Opção B: Railway (Gratuito/Pago)

#### 1. Criar conta
- Acesse: https://railway.app
- Login com GitHub

#### 2. Deploy
1. Clique em "New Project"
2. Selecione "Deploy from GitHub repo"
3. Conecte seu repositório
4. Configure variáveis de ambiente
5. Deploy automático

### Opção C: DigitalOcean (VPS - $5/mês)

#### 1. Criar Droplet
- Acesse: https://digitalocean.com
- Crie um Droplet Ubuntu
- Escolha o plano de $5/mês

#### 2. Configurar servidor

```bash
# Conectar via SSH
ssh root@seu_ip

# Atualizar sistema
apt update && apt upgrade -y

# Instalar Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs

# Instalar PM2
npm install -g pm2

# Instalar Nginx
apt install -y nginx

# Clonar projeto
git clone seu_repositorio
cd seu_projeto

# Instalar dependências
npm install

# Configurar .env
nano .env
# Cole as configurações

# Iniciar com PM2
pm2 start server/index.js --name whatsapp-api
pm2 startup
pm2 save

# Configurar Nginx
nano /etc/nginx/sites-available/default
```

Configuração Nginx:
```nginx
server {
    listen 80;
    server_name seu_dominio.com;

    location / {
        proxy_pass http://localhost:3001;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

```bash
# Reiniciar Nginx
systemctl restart nginx
```

---

## 🔧 PARTE 4: Conectar Frontend ao Backend

### 1. Atualizar URL da API no Frontend

Edite `client/src/lib/api.js`:

```javascript
const api = axios.create({
  baseURL: 'https://seu-app-whatsapp.herokuapp.com/api',
  // OU
  // baseURL: 'https://api.seudominio.com/api',
});
```

### 2. Rebuild e Upload

```bash
cd client
npm run build
```

Faça upload novamente dos arquivos de `client/dist` para a HostGator.

---

## 🔒 PARTE 5: Configurar CORS no Backend

Edite `server/index.js`:

```javascript
const cors = require('cors');

app.use(cors({
  origin: [
    'https://seudominio.com',
    'http://localhost:3000'
  ],
  credentials: true
}));
```

---

## ✅ PARTE 6: Checklist Final

### Backend (Heroku/Railway/VPS):
- [ ] Código do backend deployado
- [ ] Variáveis de ambiente configuradas
- [ ] Banco de dados MySQL conectado
- [ ] API funcionando (teste: https://sua-api.com/api/auth/verify)
- [ ] CORS configurado

### Frontend (HostGator):
- [ ] Build do React criado (`npm run build`)
- [ ] Arquivos de `client/dist` enviados para `public_html`
- [ ] `.htaccess` configurado
- [ ] URL da API atualizada no código
- [ ] Site acessível (https://seudominio.com)

### Banco de Dados:
- [ ] Tabelas criadas no MySQL
- [ ] Usuário admin criado
- [ ] IP do servidor backend liberado no firewall

---

## 🐛 Troubleshooting

### Erro: "Failed to fetch" no frontend
- Verifique se a URL da API está correta
- Confirme que o CORS está configurado
- Teste a API diretamente no navegador

### Erro: "Can't connect to MySQL"
- Libere o IP do servidor backend no cPanel
- Vá em: cPanel > Remote MySQL
- Adicione o IP do Heroku/Railway/VPS

### Frontend mostra página em branco
- Verifique se o `.htaccess` está correto
- Confirme que todos os arquivos foram enviados
- Abra o console do navegador (F12) para ver erros

### Erro 404 ao navegar
- Problema no `.htaccess`
- Reescreva as regras de rewrite

---

## 💰 Custos Estimados

### Opção 1: HostGator + Heroku
- HostGator: Já pago
- Heroku Free: $0/mês (limitado)
- Heroku Hobby: $7/mês
- **Total: $0-7/mês**

### Opção 2: HostGator + Railway
- HostGator: Já pago
- Railway: $5/mês (após trial)
- **Total: $5/mês**

### Opção 3: HostGator + DigitalOcean
- HostGator: Já pago
- DigitalOcean VPS: $5/mês
- **Total: $5/mês**

### Opção 4: VPS HostGator
- Upgrade para VPS: ~$20/mês
- Tudo em um lugar
- **Total: $20/mês**

---

## 🎯 Recomendação Final

Para começar:
1. **Frontend na HostGator** (você já tem)
2. **Backend no Heroku** (gratuito para começar)
3. Depois migrar para VPS se precisar de mais recursos

---

## 📞 Próximos Passos

1. Escolha onde hospedar o backend (Heroku/Railway/VPS)
2. Faça o build do frontend: `cd client && npm run build`
3. Envie arquivos de `client/dist` para HostGator
4. Configure o backend no serviço escolhido
5. Atualize a URL da API no frontend
6. Teste tudo!

Precisa de ajuda com alguma etapa específica?
