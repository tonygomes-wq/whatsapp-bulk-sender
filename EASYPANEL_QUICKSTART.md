# ⚡ EasyPanel - Guia Rápido

## 🎯 3 Opções de Deploy

### Opção 1: Deploy Simples (Recomendado) ⭐

**Usa:** Banco MySQL remoto (HostGator)  
**Vantagem:** Mais simples, banco já configurado  

**Arquivos criados:**
- ✅ `Dockerfile`
- ✅ `docker-compose.yml`
- ✅ `.dockerignore`

**Como fazer:**

1. **Subir para GitHub:**
```bash
git init
git add .
git commit -m "Deploy EasyPanel"
git branch -M main
git remote add origin https://github.com/seu-usuario/whatsapp-bulk.git
git push -u origin main
```

2. **No EasyPanel:**
   - Create Project → `whatsapp-bulk-sender`
   - Add Service → App
   - Source: GitHub → Conecte e selecione repo
   - Build: Dockerfile
   - Port: `3001`
   - Environment Variables:
     ```
     NODE_ENV=production
     DB_HOST=162.241.3.9
     DB_USER=wats
     DB_PASSWORD=5mmI?\$lc;TW<hI7e1N+gI,w6N>
     DB_NAME=faceso56_wats
     DB_PORT=3306
     JWT_SECRET=seu_secret_super_seguro_123456
     EVOLUTION_API_URL=sua_url
     EVOLUTION_API_KEY=sua_chave
     ```
   - Deploy!

3. **Configurar Domínio:**
   - Settings → Domains → Add Domain
   - `whatsapp.seudominio.com`
   - Enable HTTPS ✅

**Pronto!** Acesse: `https://whatsapp.seudominio.com`

---

### Opção 2: Deploy com Docker Compose

**Usa:** Banco MySQL remoto (HostGator)  
**Vantagem:** Mais controle via arquivo YAML  

**Como fazer:**

1. **Upload do projeto para servidor:**
```bash
# Via Git
git clone seu-repo
cd whatsapp-bulk-sender
```

2. **No EasyPanel:**
   - Create Project → `whatsapp-bulk-sender`
   - Add Service → Docker Compose
   - Paste o conteúdo de `docker-compose.yml`
   - Ou aponte para o arquivo no servidor
   - Deploy!

3. **Ou via CLI no servidor:**
```bash
docker-compose up -d
```

---

### Opção 3: Deploy Completo (MySQL Local)

**Usa:** MySQL no próprio EasyPanel  
**Vantagem:** Tudo em um só lugar, mais rápido  

**Arquivo:** `docker-compose.full.yml`

**Como fazer:**

1. **No EasyPanel:**
   - Create Project → `whatsapp-bulk-sender`
   - Add Service → Docker Compose
   - Cole o conteúdo de `docker-compose.full.yml`
   - Deploy!

2. **Criar usuário admin:**
```bash
# Acesse o container
docker exec -it whatsapp-bulk-sender sh

# Dentro do container
npm run create-admin
exit
```

---

## 🚀 Comandos Úteis

### Testar build local:
```bash
docker build -t whatsapp-test .
docker run -p 3001:3001 --env-file .env whatsapp-test
```

### Ver logs:
```bash
docker logs -f whatsapp-bulk-sender
```

### Reiniciar:
```bash
docker-compose restart
```

### Parar:
```bash
docker-compose down
```

### Atualizar:
```bash
git pull
docker-compose up -d --build
```

---

## 📋 Checklist Rápido

**Opção 1 (GitHub + EasyPanel):**
- [ ] Código no GitHub
- [ ] Projeto criado no EasyPanel
- [ ] Serviço configurado (GitHub source)
- [ ] Variáveis de ambiente adicionadas
- [ ] Deploy realizado
- [ ] Domínio configurado
- [ ] HTTPS habilitado
- [ ] Teste de acesso OK

**Opção 2 (Docker Compose):**
- [ ] `docker-compose.yml` configurado
- [ ] Variáveis ajustadas
- [ ] Deploy no EasyPanel
- [ ] Domínio configurado
- [ ] Teste de acesso OK

**Opção 3 (MySQL Local):**
- [ ] `docker-compose.full.yml` configurado
- [ ] Deploy no EasyPanel
- [ ] Aguardar MySQL iniciar
- [ ] Criar usuário admin
- [ ] Domínio configurado
- [ ] Teste de acesso OK

---

## 🌐 Configurar DNS

No seu provedor de domínio, adicione:

```
Tipo: A
Host: whatsapp (ou @)
Valor: IP_DO_SEU_SERVIDOR_EASYPANEL
TTL: 3600
```

---

## 🔧 Variáveis de Ambiente

**Obrigatórias:**
```env
NODE_ENV=production
DB_HOST=162.241.3.9
DB_USER=wats
DB_PASSWORD=5mmI?\$lc;TW<hI7e1N+gI,w6N>
DB_NAME=faceso56_wats
DB_PORT=3306
JWT_SECRET=seu_secret_super_seguro_123456
```

**Opcionais:**
```env
EVOLUTION_API_URL=https://sua-evolution-api.com
EVOLUTION_API_KEY=sua_chave_api
PORT=3001
```

---

## 🎯 Recomendação

Para começar, use **Opção 1** (GitHub + EasyPanel):
- ✅ Mais simples
- ✅ Auto-deploy quando fizer push
- ✅ Usa banco já configurado
- ✅ Interface visual fácil

Depois, se precisar, migre para Opção 3 (MySQL local) para melhor performance.

---

## 📞 Próximo Passo

Escolha uma opção e siga o passo a passo acima!

**Precisa de ajuda com alguma etapa específica?**
