# 📱 WhatsApp Bulk Sender

Sistema completo de disparo em massa de WhatsApp com Evolution API. Plataforma SaaS multi-usuário com interface moderna e intuitiva.

## ✨ Funcionalidades

### 🔐 Autenticação e Usuários
- Sistema de login seguro com JWT
- Gerenciamento de múltiplos usuários
- Perfis de administrador e usuário comum
- Cada usuário tem seus próprios contatos isolados

### 📇 Gerenciamento de Contatos
- Cadastro manual de contatos (nome + WhatsApp)
- Importação em massa via CSV
- Template CSV compatível com Excel e Google Sheets
- Nome opcional, WhatsApp obrigatório
- Busca e filtros avançados

### 🏷️ Sistema de Categorias
- Criação de categorias personalizadas
- Cores customizáveis para organização visual
- Atribuição de múltiplas categorias por contato
- Filtros por categoria

### 🚀 Disparo em Massa
- Seleção de contatos individual ou por categoria
- Editor de mensagem com preview em tempo real
- Macro `{nome}` para personalização automática
- Fila de disparo visual com progresso
- Intervalo aleatório entre 2-10 segundos
- Barra de progresso individual por mensagem
- Estatísticas em tempo real (enviados/falhas)
- Tela de conclusão com confetes 🎉

### 📊 Recursos Adicionais
- Interface responsiva (mobile e desktop)
- Design moderno com TailwindCSS
- Notificações toast elegantes
- Histórico de campanhas
- Relatórios de envio

## 🛠️ Tecnologias

### Backend
- **Node.js** + **Express** - API REST
- **MySQL** - Banco de dados
- **JWT** - Autenticação
- **bcryptjs** - Hash de senhas
- **Multer** - Upload de arquivos
- **csv-parser** - Processamento de CSV
- **Axios** - Integração com Evolution API

### Frontend
- **React 18** - Framework UI
- **Vite** - Build tool
- **TailwindCSS** - Estilização
- **React Router** - Navegação
- **Zustand** - State management
- **Lucide React** - Ícones
- **React Hot Toast** - Notificações

## 📋 Pré-requisitos

- Node.js 16+ instalado
- MySQL 5.7+ instalado e rodando
- Evolution API configurada e rodando
- Git (opcional)

## 🚀 Instalação

### 1. Clone o repositório
```bash
git clone <seu-repositorio>
cd wats
```

### 2. Configure o banco de dados

Crie o banco de dados MySQL:
```bash
mysql -u root -p < database/schema.sql
```

Ou execute manualmente:
```sql
CREATE DATABASE whatsapp_bulk_sender;
USE whatsapp_bulk_sender;
-- Execute o conteúdo de database/schema.sql
```

### 3. Configure as variáveis de ambiente

Copie o arquivo de exemplo:
```bash
copy .env.example .env
```

Edite o arquivo `.env` com suas configurações:
```env
# Database
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=sua_senha_mysql
DB_NAME=whatsapp_bulk_sender
DB_PORT=3306

# JWT
JWT_SECRET=mude_isso_para_algo_seguro_e_aleatorio

# Server
PORT=3001

# Evolution API
EVOLUTION_API_URL=https://sua-evolution-api.com
EVOLUTION_API_KEY=sua_chave_api
```

### 4. Instale as dependências

**Backend:**
```bash
npm install
```

**Frontend:**
```bash
cd client
npm install
cd ..
```

### 5. Inicie o sistema

**Modo desenvolvimento (backend + frontend):**
```bash
npm run dev
```

Ou inicie separadamente:

**Backend:**
```bash
npm run server
```

**Frontend:**
```bash
npm run client
```

### 6. Acesse o sistema

- Frontend: http://localhost:3000
- Backend API: http://localhost:3001/api

**Login padrão:**
- Usuário: `admin`
- Senha: `admin123`

⚠️ **IMPORTANTE:** Altere a senha padrão após o primeiro login!

## 📁 Estrutura do Projeto

```
wats/
├── server/                 # Backend
│   ├── config/            # Configurações (DB)
│   ├── middleware/        # Middlewares (auth)
│   ├── routes/            # Rotas da API
│   │   ├── auth.js       # Autenticação
│   │   ├── users.js      # Usuários
│   │   ├── contacts.js   # Contatos
│   │   ├── categories.js # Categorias
│   │   └── campaigns.js  # Campanhas
│   └── index.js          # Servidor principal
├── client/                # Frontend
│   ├── src/
│   │   ├── components/   # Componentes React
│   │   │   ├── ui/      # Componentes UI base
│   │   │   └── Layout.jsx
│   │   ├── pages/       # Páginas
│   │   │   ├── Login.jsx
│   │   │   ├── Contacts.jsx
│   │   │   ├── Categories.jsx
│   │   │   ├── Send.jsx
│   │   │   └── Users.jsx
│   │   ├── store/       # Zustand stores
│   │   ├── lib/         # Utilitários
│   │   ├── App.jsx
│   │   └── main.jsx
│   ├── index.html
│   └── package.json
├── database/
│   └── schema.sql        # Schema do banco
├── .env.example          # Exemplo de variáveis
├── package.json
└── README.md
```

## 🔧 Configuração da Evolution API

1. Tenha uma instância da Evolution API rodando
2. Crie uma instância no painel da Evolution API
3. Conecte seu WhatsApp via QR Code
4. Anote o nome da instância e a API Key
5. Configure no arquivo `.env`

**Formato da URL da API:**
```
EVOLUTION_API_URL=https://api.evolution.com
EVOLUTION_API_KEY=sua-chave-aqui
```

**Nome da instância:**
Digite o nome da sua instância na tela de disparo do sistema.

## 📝 Como Usar

### 1. Criar Categorias
- Acesse "Categorias"
- Clique em "Nova Categoria"
- Escolha nome e cor
- Salve

### 2. Adicionar Contatos

**Manual:**
- Acesse "Contatos"
- Clique em "Novo Contato"
- Preencha nome (opcional) e telefone
- Selecione categorias
- Salve

**Importação CSV:**
- Baixe o template clicando em "Template"
- Preencha com seus dados (nome e telefone)
- Clique em "Importar CSV"
- Selecione o arquivo

**Formato do CSV:**
```csv
nome,telefone
João Silva,11999999999
Maria Santos,11988888888
```

### 3. Fazer Disparo

1. Acesse "Disparar"
2. Selecione uma categoria ou contatos específicos
3. Clique em "Próximo"
4. Digite o nome da sua instância Evolution API
5. Escreva sua mensagem
6. Use `{nome}` para personalizar com o nome do contato
7. Clique em "Iniciar Disparo"
8. Acompanhe o progresso em tempo real

### 4. Gerenciar Usuários (Admin)

- Acesse "Usuários"
- Clique em "Novo Usuário"
- Preencha os dados
- Marque "Administrador" se necessário
- Salve

## 🔒 Segurança

- Senhas criptografadas com bcrypt
- Autenticação JWT com expiração
- Validação de dados no backend
- Proteção contra SQL Injection
- CORS configurado
- Isolamento de dados por usuário

## 🐛 Troubleshooting

### Erro de conexão com MySQL
```
✗ Erro ao conectar ao MySQL: Access denied
```
**Solução:** Verifique usuário e senha no arquivo `.env`

### Erro ao importar CSV
```
Erro ao processar arquivo CSV
```
**Solução:** Certifique-se que o CSV está em UTF-8 e segue o formato correto

### Erro ao enviar mensagens
```
Erro ao enviar mensagem
```
**Solução:** 
- Verifique se a Evolution API está rodando
- Confirme a URL e API Key no `.env`
- Verifique se o nome da instância está correto
- Certifique-se que o WhatsApp está conectado

### Porta já em uso
```
Error: listen EADDRINUSE: address already in use :::3001
```
**Solução:** Altere a porta no `.env` ou mate o processo:
```bash
# Windows
netstat -ano | findstr :3001
taskkill /PID <PID> /F

# Linux/Mac
lsof -ti:3001 | xargs kill
```

## 📦 Build para Produção

```bash
# Build do frontend
cd client
npm run build

# Inicie o servidor
cd ..
set NODE_ENV=production
npm start
```

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fork o projeto
2. Crie uma branch (`git checkout -b feature/nova-funcionalidade`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova funcionalidade'`)
4. Push para a branch (`git push origin feature/nova-funcionalidade`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 💡 Suporte

Para suporte, abra uma issue no GitHub ou entre em contato.

## 🎯 Roadmap

- [ ] Dashboard com estatísticas
- [ ] Agendamento de disparos
- [ ] Envio de imagens e arquivos
- [ ] Templates de mensagens salvos
- [ ] Webhooks para notificações
- [ ] API pública
- [ ] Testes automatizados
- [ ] Docker compose
- [ ] Logs detalhados

## 👨‍💻 Autor

Desenvolvido com ❤️ para facilitar disparos em massa no WhatsApp

---

**⚠️ Aviso Legal:** Use este sistema de forma responsável e de acordo com os Termos de Serviço do WhatsApp. O uso inadequado pode resultar em banimento da sua conta.
