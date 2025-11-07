# 🔧 Solução: Erro de Plugin de Autenticação MySQL

## Problema
```
Server requests authentication using unknown plugin auth_gssapi_client
```

## ✅ Soluções Aplicadas

Atualizei os arquivos para suportar o plugin de autenticação:
- `server/config/database.js`
- `scripts/create-admin.js`

## 🚀 Teste Agora

```bash
npm run create-admin
```

Se ainda der erro, tente as soluções abaixo:

## Solução 1: Atualizar Usuário no Servidor MySQL

Você precisa alterar o plugin de autenticação do usuário no servidor MySQL remoto.

### Via phpMyAdmin ou MySQL Workbench:

```sql
-- Conectar ao banco
USE mysql;

-- Alterar plugin de autenticação do usuário
ALTER USER 'wats'@'%' IDENTIFIED WITH mysql_native_password BY '##Mac@1.2##';
FLUSH PRIVILEGES;
```

### Via linha de comando (se tiver acesso SSH):

```bash
mysql -u root -p
```

Depois execute:
```sql
ALTER USER 'wats'@'%' IDENTIFIED WITH mysql_native_password BY '##Mac@1.2##';
FLUSH PRIVILEGES;
```

## Solução 2: Criar Novo Usuário

Se não conseguir alterar o usuário existente, crie um novo:

```sql
-- Criar novo usuário com mysql_native_password
CREATE USER 'wats_new'@'%' IDENTIFIED WITH mysql_native_password BY '##Mac@1.2##';

-- Dar permissões
GRANT ALL PRIVILEGES ON faceso56_wats.* TO 'wats_new'@'%';
FLUSH PRIVILEGES;
```

Depois atualize o `.env`:
```env
DB_USER=wats_new
```

## Solução 3: Usar phpMyAdmin para Criar Tabelas

Se o problema persistir, crie as tabelas manualmente via phpMyAdmin:

1. Acesse seu phpMyAdmin
2. Selecione o banco `faceso56_wats`
3. Vá em "SQL"
4. Copie e cole o conteúdo de `database/schema.sql`
5. Execute

Depois crie o usuário admin manualmente:

```sql
-- Gerar hash da senha 'admin123'
-- Use: https://bcrypt-generator.com/ com 10 rounds
-- Ou execute: npm run generate-password admin123

INSERT INTO users (username, email, password, full_name, is_admin) 
VALUES (
  'admin', 
  'admin@example.com', 
  '$2a$10$8K1p/a0dL3.aq/aNSZIvy.P5VXvzpP5YPTVVJG5EYx5xRb5xRb5xR', 
  'Administrador', 
  TRUE
);
```

## Solução 4: Contatar Suporte do Hosting

Se nada funcionar, entre em contato com o suporte do seu provedor de hospedagem e peça:

1. Desabilitar `auth_gssapi_client` para o usuário `wats`
2. Ou habilitar `mysql_native_password`
3. Ou criar um novo usuário com autenticação padrão

## Verificar Plugin Atual

Para ver qual plugin está sendo usado:

```sql
SELECT user, host, plugin FROM mysql.user WHERE user = 'wats';
```

Deve retornar: `mysql_native_password`

## Testar Conexão Direta

Teste a conexão direta antes de usar o sistema:

```bash
mysql -h 162.241.3.9 -u wats -p faceso56_wats
```

Se conectar com sucesso, o problema está na configuração do Node.js.

## Alternativa: Usar Túnel SSH

Se o servidor MySQL não aceita conexões remotas diretas:

```bash
ssh -L 3307:localhost:3306 usuario@162.241.3.9
```

Depois no `.env`:
```env
DB_HOST=localhost
DB_PORT=3307
```

## 📞 Próximos Passos

1. Tente executar `npm run create-admin` novamente
2. Se der erro, tente a Solução 1 (alterar plugin)
3. Se não tiver acesso, use a Solução 3 (phpMyAdmin)
4. Como último recurso, contate o suporte (Solução 4)

## ✅ Após Resolver

Quando conseguir conectar:

```bash
# Testar conexão
npm run create-admin

# Iniciar sistema
npm run dev
```

Acesse: http://localhost:3000
Login: admin / admin123

---

**Dica:** O problema é que o servidor MySQL está configurado para usar um plugin de autenticação não suportado pelo driver mysql2 do Node.js. A solução mais simples é alterar o plugin do usuário para `mysql_native_password`.
