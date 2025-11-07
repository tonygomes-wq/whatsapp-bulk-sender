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
