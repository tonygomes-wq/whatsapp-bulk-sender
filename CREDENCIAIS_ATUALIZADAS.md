# ✅ Credenciais do Banco de Dados Atualizadas

## 🔄 Novas Credenciais Configuradas

```env
DB_HOST=162.241.3.9
DB_USER=wats
DB_PASSWORD=##Mac@1.2##
DB_NAME=faceso56_wats
DB_PORT=3306
```

## 📝 Arquivos Atualizados

Todos os arquivos foram atualizados com as novas credenciais:

✅ `.env.production` - Arquivo de configuração principal
✅ `CONFIG_DATABASE.md` - Documentação de configuração
✅ `FIX_AUTH_PLUGIN.md` - Guia de correção de autenticação

## 🚀 Próximos Passos

### 1. Copiar arquivo de configuração

**Windows:**
```bash
copy .env.production .env
```

**Linux/Mac:**
```bash
cp .env.production .env
```

### 2. Criar tabelas no banco remoto

Escolha uma das opções:

#### Opção A - Via phpMyAdmin (Mais Fácil):
1. Acesse seu phpMyAdmin
2. Selecione o banco `faceso56_wats`
3. Vá em "SQL"
4. Abra o arquivo `database/schema.sql`
5. Copie todo o conteúdo
6. Cole no phpMyAdmin
7. Clique em "Executar"

#### Opção B - Via MySQL Workbench:
1. Abra MySQL Workbench
2. Crie nova conexão:
   - Hostname: `162.241.3.9`
   - Port: `3306`
   - Username: `wats`
   - Password: `##Mac@1.2##`
3. Conecte
4. Abra o arquivo `database/schema.sql`
5. Execute (Ctrl+Shift+Enter)

#### Opção C - Via linha de comando:
```bash
mysql -h 162.241.3.9 -u wats -p faceso56_wats < database/schema.sql
```
Senha: `##Mac@1.2##`

### 3. Resolver problema de autenticação

Se aparecer o erro `auth_gssapi_client`, execute no phpMyAdmin:

```sql
ALTER USER 'wats'@'%' IDENTIFIED WITH mysql_native_password BY '##Mac@1.2##';
FLUSH PRIVILEGES;
```

### 4. Criar usuário admin

```bash
npm run create-admin
```

Isso criará:
- **Usuário:** admin
- **Senha:** admin123

### 5. Iniciar o sistema

```bash
# Instalar dependências (se ainda não instalou)
npm install
cd client && npm install && cd ..

# Iniciar sistema completo
npm run dev
```

### 6. Acessar o sistema

Abra o navegador em: **http://localhost:3000**

**Login:**
- Usuário: `admin`
- Senha: `admin123`

## ⚠️ Importante

### 1. Firewall
Certifique-se que seu IP está liberado no servidor MySQL. Se não conseguir conectar:
- Acesse o cPanel
- Vá em "Remote MySQL"
- Adicione seu IP ou use `%` (qualquer IP)

### 2. Permissões do Usuário
Verifique se o usuário `wats` tem permissões:

```sql
SHOW GRANTS FOR 'wats'@'%';
```

Deve ter algo como:
```
GRANT ALL PRIVILEGES ON faceso56_wats.* TO 'wats'@'%'
```

Se não tiver, execute:
```sql
GRANT ALL PRIVILEGES ON faceso56_wats.* TO 'wats'@'%';
FLUSH PRIVILEGES;
```

### 3. Alterar JWT_SECRET
No arquivo `.env`, altere para algo seguro:
```env
JWT_SECRET=seu_valor_super_secreto_e_aleatorio_aqui
```

Gere um valor aleatório:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### 4. Configurar Evolution API
No arquivo `.env`, configure:
```env
EVOLUTION_API_URL=https://sua-evolution-api.com
EVOLUTION_API_KEY=sua_chave_api_aqui
```

## 🐛 Troubleshooting

### Erro: "Access denied"
- Verifique se copiou `.env.production` para `.env`
- Confirme usuário e senha
- Verifique permissões do usuário no MySQL

### Erro: "Can't connect to MySQL server"
- Verifique se seu IP está liberado no firewall
- Confirme se a porta 3306 está aberta
- Teste: `ping 162.241.3.9`

### Erro: "Unknown database"
- Confirme que o banco `faceso56_wats` existe
- Verifique no phpMyAdmin ou cPanel

### Erro: "auth_gssapi_client"
- Execute a query de alteração de plugin (passo 3)
- Ou consulte o arquivo `FIX_AUTH_PLUGIN.md`

## ✅ Checklist Final

Antes de usar o sistema:

- [ ] Arquivo `.env` criado (copiado de `.env.production`)
- [ ] Tabelas criadas no banco `faceso56_wats`
- [ ] Problema de autenticação resolvido (se houver)
- [ ] Usuário admin criado
- [ ] JWT_SECRET alterado
- [ ] Evolution API configurada
- [ ] Dependências instaladas
- [ ] Sistema iniciado com `npm run dev`
- [ ] Login funcionando em http://localhost:3000

## 📞 Suporte

Se tiver problemas:
1. Verifique os logs no terminal
2. Consulte `CONFIG_DATABASE.md`
3. Consulte `FIX_AUTH_PLUGIN.md`
4. Verifique o FAQ.md

---

**Tudo pronto!** Suas credenciais estão configuradas. Siga os passos acima para iniciar o sistema.
