# 🚀 Guia de Instalação Rápida

## Windows

### 1. Instalar Node.js
- Baixe em: https://nodejs.org/
- Versão recomendada: LTS (Long Term Support)
- Execute o instalador e siga as instruções

### 2. Instalar MySQL
- Baixe em: https://dev.mysql.com/downloads/installer/
- Execute o instalador
- Durante a instalação, anote a senha do root
- Deixe a porta padrão 3306

### 3. Configurar o Projeto

Abra o PowerShell ou CMD na pasta do projeto:

```powershell
# Instalar dependências do backend
npm install

# Instalar dependências do frontend
cd client
npm install
cd ..

# Copiar arquivo de configuração
copy .env.example .env
```

### 4. Configurar Banco de Dados

Abra o MySQL Workbench ou linha de comando:

```sql
mysql -u root -p
```

Digite a senha e execute:

```sql
CREATE DATABASE whatsapp_bulk_sender;
USE whatsapp_bulk_sender;
source C:/wats/database/schema.sql
```

Ou importe manualmente o arquivo `database/schema.sql` pelo MySQL Workbench.

### 5. Editar Configurações

Abra o arquivo `.env` com o Bloco de Notas e configure:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=SUA_SENHA_MYSQL_AQUI
DB_NAME=whatsapp_bulk_sender
DB_PORT=3306

JWT_SECRET=mude_para_algo_aleatorio_e_seguro

PORT=3001

EVOLUTION_API_URL=https://sua-evolution-api.com
EVOLUTION_API_KEY=sua_chave_api
```

### 6. Iniciar o Sistema

```powershell
npm run dev
```

Aguarde alguns segundos e acesse:
- http://localhost:3000

Login padrão:
- Usuário: `admin`
- Senha: `admin123`

## Linux / Mac

### 1. Instalar Node.js

**Ubuntu/Debian:**
```bash
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt-get install -y nodejs
```

**Mac (com Homebrew):**
```bash
brew install node
```

### 2. Instalar MySQL

**Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install mysql-server
sudo mysql_secure_installation
```

**Mac:**
```bash
brew install mysql
brew services start mysql
```

### 3. Configurar o Projeto

```bash
# Instalar dependências
npm install
cd client && npm install && cd ..

# Copiar configuração
cp .env.example .env
```

### 4. Configurar Banco de Dados

```bash
mysql -u root -p < database/schema.sql
```

### 5. Editar Configurações

```bash
nano .env
# ou
vim .env
```

Configure conforme necessário.

### 6. Iniciar o Sistema

```bash
npm run dev
```

## Docker (Opcional)

### Criar arquivo docker-compose.yml

```yaml
version: '3.8'

services:
  mysql:
    image: mysql:8
    environment:
      MYSQL_ROOT_PASSWORD: root123
      MYSQL_DATABASE: whatsapp_bulk_sender
    ports:
      - "3306:3306"
    volumes:
      - mysql_data:/var/lib/mysql
      - ./database/schema.sql:/docker-entrypoint-initdb.d/schema.sql

  app:
    build: .
    ports:
      - "3001:3001"
      - "3000:3000"
    depends_on:
      - mysql
    environment:
      DB_HOST: mysql
      DB_USER: root
      DB_PASSWORD: root123
      DB_NAME: whatsapp_bulk_sender

volumes:
  mysql_data:
```

### Iniciar com Docker

```bash
docker-compose up -d
```

## Verificação

Após a instalação, verifique:

1. ✅ Backend rodando em http://localhost:3001/api/health
2. ✅ Frontend acessível em http://localhost:3000
3. ✅ Login funcionando
4. ✅ Banco de dados conectado

## Problemas Comuns

### "Cannot find module"
```bash
npm install
cd client && npm install
```

### "Port already in use"
Altere a porta no `.env` ou mate o processo:
```bash
# Windows
netstat -ano | findstr :3001
taskkill /PID <PID> /F

# Linux/Mac
lsof -ti:3001 | xargs kill -9
```

### "Access denied for user"
Verifique usuário e senha do MySQL no `.env`

### Erro ao importar CSV
Certifique-se que o arquivo está em UTF-8

## Próximos Passos

1. ✅ Altere a senha do admin
2. ✅ Configure a Evolution API
3. ✅ Crie suas categorias
4. ✅ Importe seus contatos
5. ✅ Faça seu primeiro disparo!

## Suporte

Se encontrar problemas, verifique:
- Logs do servidor no terminal
- Console do navegador (F12)
- Arquivo README.md para mais detalhes
