# 🔧 Configuração do Banco de Dados

## ✅ Banco de Dados Configurado

Suas credenciais foram configuradas no arquivo `.env.production`:

```env
DB_HOST=162.241.3.9
DB_USER=wats
DB_PASSWORD=##Mac@1.2##
DB_NAME=faceso56_wats
DB_PORT=3306
```

## 📋 Próximos Passos

### 1. Copiar arquivo de configuração

```bash
copy .env.production .env
```

Ou manualmente:
1. Abra o arquivo `.env.production`
2. Copie todo o conteúdo
3. Crie um novo arquivo chamado `.env` na raiz do projeto
4. Cole o conteúdo

### 2. Criar as tabelas no banco remoto

Você precisa executar o schema SQL no seu banco remoto. Existem 3 opções:

#### Opção A: Via MySQL Workbench (Recomendado)
1. Abra o MySQL Workbench
2. Crie nova conexão:
   - Hostname: `162.241.3.9`
   - Port: `3306`
   - Username: `wats`
   - Password: `##Mac@1.2##`
3. Conecte
4. Abra o arquivo `database/schema.sql`
5. Execute o script

#### Opção B: Via linha de comando
```bash
mysql -h 162.241.3.9 -u wats -p faceso56_wats < database/schema.sql
```
Quando pedir a senha, digite: `##Mac@1.2##`

#### Opção C: Via phpMyAdmin (se disponível)
1. Acesse o phpMyAdmin do seu host
2. Selecione o banco `faceso56_wats`
3. Vá em "SQL"
4. Cole o conteúdo de `database/schema.sql`
5. Execute

### 3. Testar a conexão

Depois de criar as tabelas, teste a conexão:

```bash
npm install
npm run server
```

Você deve ver:
```
✓ Conectado ao MySQL com sucesso!
🚀 Servidor rodando na porta 3001
```

### 4. Criar usuário admin

Execute o script para criar o usuário admin:

```bash
npm run create-admin
```

Isso criará o usuário:
- **Usuário:** admin
- **Senha:** admin123

### 5. Iniciar o sistema completo

```bash
npm run dev
```

Acesse: http://localhost:3000

## ⚠️ Importante - Segurança

### 1. Altere o JWT_SECRET
No arquivo `.env`, altere esta linha para algo aleatório e seguro:
```env
JWT_SECRET=seu_valor_aleatorio_super_seguro_aqui
```

Você pode gerar um com:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### 2. Configure a Evolution API
No arquivo `.env`, configure:
```env
EVOLUTION_API_URL=https://sua-evolution-api.com
EVOLUTION_API_KEY=sua_chave_api
```

### 3. Firewall do Banco
Certifique-se que o IP da sua máquina está liberado no firewall do servidor MySQL remoto (162.241.3.9).

Se tiver problemas de conexão, pode ser necessário:
- Liberar seu IP no cPanel/WHM
- Verificar se a porta 3306 está aberta
- Confirmar que o usuário `wats` tem permissão de acesso remoto

## 🔍 Verificar Permissões do Usuário

Se tiver acesso ao servidor, verifique as permissões:

```sql
SELECT host, user FROM mysql.user WHERE user = 'wats';
```

O host deve ser `%` (qualquer IP) ou seu IP específico.

Para dar permissão remota (se necessário):
```sql
GRANT ALL PRIVILEGES ON faceso56_wats.* TO 'wats'@'%' IDENTIFIED BY '##Mac@1.2##';
FLUSH PRIVILEGES;
```

## 🐛 Troubleshooting

### Erro: "Access denied"
- Verifique usuário e senha no `.env`
- Confirme que o usuário tem permissão remota
- Verifique se o IP está liberado no firewall

### Erro: "Can't connect to MySQL server"
- Verifique se a porta 3306 está aberta
- Confirme o host: `162.241.3.9`
- Teste ping: `ping 162.241.3.9`
- Verifique firewall do servidor

### Erro: "Unknown database"
- Confirme o nome do banco: `faceso56_wats`
- Verifique se o banco existe no servidor

### Tabelas já existem
Se as tabelas já existirem, o script não dará erro por causa do `IF NOT EXISTS`.

## ✅ Checklist

- [ ] Arquivo `.env` criado com as credenciais
- [ ] Schema SQL executado no banco remoto
- [ ] Conexão testada com sucesso
- [ ] Usuário admin criado
- [ ] JWT_SECRET alterado
- [ ] Evolution API configurada
- [ ] Sistema iniciado e funcionando

## 📞 Suporte

Se tiver problemas:
1. Verifique os logs do servidor
2. Confirme as credenciais
3. Teste a conexão direta com MySQL Workbench
4. Verifique firewall e permissões

---

**Próximo passo:** Copie `.env.production` para `.env` e execute o schema SQL!
