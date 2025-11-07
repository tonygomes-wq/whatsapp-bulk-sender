# 🚀 Próximos Passos

Parabéns! Seu sistema de disparo em massa de WhatsApp está pronto. Siga este guia para colocá-lo em funcionamento.

## 📝 Checklist de Configuração

### 1. ✅ Instalar Dependências

```bash
# Backend
npm install

# Frontend
cd client
npm install
cd ..
```

### 2. ✅ Configurar Banco de Dados

```bash
# Criar banco e tabelas
mysql -u root -p < database/schema.sql

# Ou criar admin manualmente
npm run create-admin
```

### 3. ✅ Configurar Variáveis de Ambiente

```bash
# Copiar arquivo de exemplo
copy .env.example .env

# Editar com suas configurações
notepad .env
```

**Configurações obrigatórias:**
- ✅ DB_HOST, DB_USER, DB_PASSWORD, DB_NAME
- ✅ JWT_SECRET (use algo aleatório e seguro)
- ✅ EVOLUTION_API_URL e EVOLUTION_API_KEY

### 4. ✅ Testar o Sistema

```bash
# Iniciar em modo desenvolvimento
npm run dev
```

Acesse: http://localhost:3000

**Login padrão:**
- Usuário: `admin`
- Senha: `admin123`

## 🎯 Primeiros Passos no Sistema

### 1. Alterar Senha do Admin
1. Faça login
2. Vá em "Usuários"
3. Edite o admin
4. Altere a senha

### 2. Criar Categorias
1. Acesse "Categorias"
2. Clique em "Nova Categoria"
3. Crie categorias como:
   - Clientes
   - Prospects
   - Fornecedores
   - VIP
   - etc.

### 3. Importar Contatos
1. Acesse "Contatos"
2. Baixe o template CSV
3. Preencha com seus dados
4. Importe o arquivo

### 4. Fazer Primeiro Disparo
1. Acesse "Disparar"
2. Selecione uma categoria
3. Escreva sua mensagem
4. Use `{nome}` para personalizar
5. Digite o nome da sua instância Evolution API
6. Clique em "Iniciar Disparo"

## 🔧 Configuração da Evolution API

### Opção 1: Evolution API Cloud
1. Acesse https://evolution-api.com
2. Crie uma conta
3. Crie uma instância
4. Conecte seu WhatsApp
5. Copie a URL e API Key

### Opção 2: Self-Hosted
```bash
# Clonar repositório
git clone https://github.com/EvolutionAPI/evolution-api
cd evolution-api

# Instalar
npm install

# Configurar
cp .env.example .env
# Edite o .env

# Iniciar
npm start
```

### Conectar WhatsApp
1. Acesse o painel da Evolution API
2. Crie uma nova instância
3. Escaneie o QR Code com seu WhatsApp
4. Aguarde a conexão
5. Anote o nome da instância

## 📊 Testando o Sistema

### Teste 1: Criar Usuário
```
1. Login como admin
2. Ir em "Usuários"
3. Criar novo usuário
4. Fazer logout
5. Login com novo usuário
6. Verificar isolamento de dados
```

### Teste 2: Importar Contatos
```
1. Criar arquivo CSV:
   nome,telefone
   Teste 1,11999999999
   Teste 2,11988888888

2. Importar
3. Verificar se apareceram
4. Atribuir categorias
```

### Teste 3: Disparo
```
1. Selecionar 2-3 contatos
2. Escrever mensagem simples
3. Fazer disparo de teste
4. Verificar recebimento no WhatsApp
```

## 🚀 Deploy em Produção

### Opção 1: VPS (Recomendado)

**Requisitos:**
- Ubuntu 20.04+
- 2GB RAM
- Node.js 16+
- MySQL 8+
- Nginx

**Passos:**
```bash
# 1. Clonar projeto
git clone seu-repo
cd wats

# 2. Instalar dependências
npm install
cd client && npm install && cd ..

# 3. Build do frontend
cd client && npm run build && cd ..

# 4. Configurar .env para produção
nano .env

# 5. Iniciar com PM2
npm install -g pm2
pm2 start server/index.js --name whatsapp-sender
pm2 startup
pm2 save

# 6. Configurar Nginx
sudo nano /etc/nginx/sites-available/whatsapp-sender
```

**Nginx config:**
```nginx
server {
    listen 80;
    server_name seu-dominio.com;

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

### Opção 2: Docker

```bash
# Build
docker build -t whatsapp-sender .

# Run
docker run -d \
  -p 3001:3001 \
  --env-file .env \
  --name whatsapp-sender \
  whatsapp-sender
```

### Opção 3: Heroku

```bash
# Login
heroku login

# Criar app
heroku create seu-app

# Adicionar MySQL
heroku addons:create cleardb:ignite

# Deploy
git push heroku main
```

## 🔒 Segurança em Produção

### Checklist de Segurança
- [ ] Alterar senha do admin
- [ ] JWT_SECRET forte e aleatório
- [ ] HTTPS configurado (SSL/TLS)
- [ ] Firewall configurado
- [ ] Backups automáticos
- [ ] Rate limiting implementado
- [ ] Logs monitorados
- [ ] Atualizações regulares

### Configurar HTTPS (Let's Encrypt)
```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d seu-dominio.com
```

## 📈 Monitoramento

### Logs
```bash
# Ver logs do PM2
pm2 logs whatsapp-sender

# Ver logs do MySQL
sudo tail -f /var/log/mysql/error.log
```

### Backup Automático
```bash
# Criar script de backup
nano /home/backup-db.sh
```

```bash
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
mysqldump -u root -p whatsapp_bulk_sender > /backups/db_$DATE.sql
find /backups -name "db_*.sql" -mtime +7 -delete
```

```bash
# Tornar executável
chmod +x /home/backup-db.sh

# Adicionar ao cron (diário às 2h)
crontab -e
0 2 * * * /home/backup-db.sh
```

## 💰 Monetização (Opcional)

### Transformar em SaaS

1. **Adicionar Planos:**
```sql
ALTER TABLE users ADD COLUMN plan VARCHAR(20) DEFAULT 'free';
ALTER TABLE users ADD COLUMN max_contacts INT DEFAULT 100;
ALTER TABLE users ADD COLUMN max_messages_day INT DEFAULT 50;
```

2. **Integrar Pagamento:**
- Stripe
- PayPal
- Mercado Pago

3. **Criar Landing Page:**
- Apresentar o produto
- Mostrar preços
- Formulário de cadastro

4. **Marketing:**
- Google Ads
- Facebook Ads
- SEO
- Conteúdo

## 📚 Recursos Adicionais

### Documentação
- [README.md](README.md) - Documentação completa
- [INSTALL.md](INSTALL.md) - Guia de instalação
- [FAQ.md](FAQ.md) - Perguntas frequentes

### Scripts Úteis
```bash
# Gerar hash de senha
npm run generate-password minhasenha

# Criar/resetar admin
npm run create-admin

# Iniciar desenvolvimento
npm run dev

# Build produção
npm run build

# Iniciar produção
npm start
```

### Comandos MySQL Úteis
```sql
-- Ver usuários
SELECT id, username, email, is_admin FROM users;

-- Ver estatísticas
SELECT 
  (SELECT COUNT(*) FROM users) as total_users,
  (SELECT COUNT(*) FROM contacts) as total_contacts,
  (SELECT COUNT(*) FROM campaigns) as total_campaigns;

-- Resetar senha de usuário
UPDATE users 
SET password = '$2a$10$...' 
WHERE username = 'usuario';
```

## 🎓 Próximos Recursos (Roadmap)

Considere implementar:
- [ ] Dashboard com gráficos
- [ ] Agendamento de disparos
- [ ] Envio de imagens/arquivos
- [ ] Templates salvos
- [ ] Webhooks
- [ ] API pública
- [ ] Relatórios PDF
- [ ] Integração com CRM
- [ ] Multi-idioma
- [ ] Dark mode

## 🤝 Comunidade

- Reporte bugs via GitHub Issues
- Contribua com Pull Requests
- Compartilhe suas melhorias
- Ajude outros usuários

## ✅ Checklist Final

Antes de considerar pronto:
- [ ] Sistema instalado e funcionando
- [ ] Banco de dados configurado
- [ ] Evolution API conectada
- [ ] Teste de disparo realizado
- [ ] Senha admin alterada
- [ ] Backup configurado
- [ ] SSL/HTTPS (se produção)
- [ ] Monitoramento ativo
- [ ] Documentação lida

## 🎉 Pronto!

Seu sistema está pronto para uso! 

**Dicas finais:**
1. Comece com poucos contatos
2. Teste bastante antes de usar em produção
3. Respeite as políticas do WhatsApp
4. Faça backups regulares
5. Monitore os logs

**Precisa de ajuda?**
- Consulte o [FAQ.md](FAQ.md)
- Abra uma issue no GitHub
- Entre em contato com a comunidade

Bom uso! 🚀📱
