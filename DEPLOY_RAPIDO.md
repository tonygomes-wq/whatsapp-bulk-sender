# 🚀 Deploy Rápido - Guia Simplificado

## ⚠️ IMPORTANTE

A HostGator compartilhada **NÃO suporta Node.js**. Você precisa separar:
- **Frontend (React)** → HostGator
- **Backend (Node.js)** → Outro servidor

## 🎯 Solução Mais Simples: Heroku + HostGator

### PASSO 1: Instalar Dependências do Frontend

```bash
cd client
npm install
```

✅ **Concluído!** Dependências instaladas.

### PASSO 2: Build do Frontend

```bash
cd client
npm run build
```

Isso criará a pasta `client/dist` com os arquivos prontos para upload.

### PASSO 3: Upload para HostGator

#### Via FTP (Recomendado):

1. **Baixe FileZilla**: https://filezilla-project.org/
2. **Conecte via FTP:**
   - Host: `ftp.seudominio.com`
   - Usuário: seu usuário cPanel
   - Senha: sua senha cPanel
   - Porta: 21

3. **Upload dos arquivos:**
   - Navegue até `public_html` no servidor
   - Delete arquivos padrão (index.html, etc)
   - Arraste TODOS os arquivos de `client/dist` para `public_html`

#### Via cPanel:

1. Acesse: `https://seudominio.com:2083`
2. Clique em **"Gerenciador de Arquivos"**
3. Vá em `public_html`
4. Delete arquivos padrão
5. Clique em "Upload"
6. Selecione todos os arquivos de `client/dist`
7. Aguarde o upload

### PASSO 4: Criar .htaccess

No `public_html`, crie um arquivo `.htaccess`:

```apache
<IfModule mod_rewrite.c>
  RewriteEngine On
  RewriteBase /
  RewriteRule ^index\.html$ - [L]
  RewriteCond %{REQUEST_FILENAME} !-f
  RewriteCond %{REQUEST_FILENAME} !-d
  RewriteRule . /index.html [L]
</IfModule>
```

### PASSO 5: Deploy do Backend no Heroku

#### 5.1 - Criar conta Heroku
- Acesse: https://heroku.com
- Crie conta gratuita

#### 5.2 - Instalar Heroku CLI
- Windows: https://devcenter.heroku.com/articles/heroku-cli
- Baixe e instale

#### 5.3 - Preparar projeto

**Criar arquivo `Procfile` na raiz do projeto:**
```
web: node server/index.js
```

**Verificar se `server/index.js` usa PORT do ambiente:**
```javascript
const PORT = process.env.PORT || 3001;
app.listen(PORT, () => {
  console.log(`🚀 Servidor rodando na porta ${PORT}`);
});
```

#### 5.4 - Deploy

```bash
# 1. Login no Heroku
heroku login

# 2. Criar app
heroku create seu-app-whatsapp

# 3. Configurar variáveis
heroku config:set DB_HOST=162.241.3.9
heroku config:set DB_USER=wats
heroku config:set DB_PASSWORD="5mmI?\$lc;TW<hI7e1N+gI,w6N>"
heroku config:set DB_NAME=faceso56_wats
heroku config:set DB_PORT=3306
heroku config:set JWT_SECRET=seu_secret_super_seguro_123456
heroku config:set EVOLUTION_API_URL=sua_url
heroku config:set EVOLUTION_API_KEY=sua_chave

# 4. Inicializar Git (se ainda não fez)
git init
git add .
git commit -m "Deploy inicial"

# 5. Deploy
git push heroku main
```

Sua API estará em: `https://seu-app-whatsapp.herokuapp.com`

### PASSO 6: Conectar Frontend ao Backend

**Edite `client/src/lib/api.js`:**

```javascript
import axios from 'axios';

const api = axios.create({
  baseURL: 'https://seu-app-whatsapp.herokuapp.com/api',
  // Substitua pela URL real do seu Heroku
});

// ... resto do código permanece igual
```

**Rebuild e upload novamente:**

```bash
cd client
npm run build
```

Faça upload dos arquivos de `client/dist` novamente para a HostGator.

### PASSO 7: Configurar CORS

**Edite `server/index.js`:**

```javascript
app.use(cors({
  origin: [
    'https://seudominio.com',
    'https://www.seudominio.com',
    'http://localhost:3000'
  ],
  credentials: true
}));
```

**Commit e deploy novamente:**

```bash
git add .
git commit -m "Configurar CORS"
git push heroku main
```

### PASSO 8: Liberar IP no MySQL

1. Acesse cPanel da HostGator
2. Vá em **"Remote MySQL"**
3. Adicione `%` (qualquer IP) ou o IP do Heroku
4. Salve

### PASSO 9: Testar

1. Acesse: `https://seudominio.com`
2. Faça login: admin / admin123
3. Teste as funcionalidades

---

## 📋 Checklist Rápido

- [ ] Dependências do frontend instaladas
- [ ] Build do frontend criado (`npm run build`)
- [ ] Arquivos enviados para HostGator
- [ ] `.htaccess` criado
- [ ] Conta Heroku criada
- [ ] Heroku CLI instalado
- [ ] `Procfile` criado
- [ ] Backend deployado no Heroku
- [ ] Variáveis de ambiente configuradas
- [ ] URL da API atualizada no frontend
- [ ] Frontend rebuilded e reenviado
- [ ] CORS configurado
- [ ] IP liberado no MySQL
- [ ] Site testado e funcionando

---

## 🐛 Problemas Comuns

### "Failed to fetch" no frontend
**Solução:** Verifique se a URL da API está correta em `client/src/lib/api.js`

### "Can't connect to MySQL" no backend
**Solução:** Libere o IP no cPanel > Remote MySQL

### Página em branco
**Solução:** Verifique o `.htaccess` e console do navegador (F12)

### Heroku: "Application error"
**Solução:** Verifique os logs: `heroku logs --tail`

---

## 💡 Alternativas ao Heroku

Se preferir outras opções:

### Railway (Mais simples)
1. Acesse: https://railway.app
2. Login com GitHub
3. "New Project" > "Deploy from GitHub"
4. Configure variáveis de ambiente
5. Deploy automático

### Render (Gratuito)
1. Acesse: https://render.com
2. "New Web Service"
3. Conecte GitHub
4. Configure e deploy

---

## 💰 Custos

- **HostGator:** Já pago
- **Heroku Free:** $0/mês (com limitações)
- **Heroku Hobby:** $7/mês (recomendado)
- **Railway:** $5/mês após trial
- **Render:** Gratuito (com limitações)

---

## 📞 Precisa de Ajuda?

Consulte o arquivo `DEPLOY_HOSTGATOR.md` para guia completo com mais opções.

---

**Boa sorte com o deploy! 🚀**
