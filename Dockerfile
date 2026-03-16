# Dockerfile principale per Railway
# Build del frontend
FROM node:18-alpine AS frontend-build
WORKDIR /app/frontend
COPY frontend/package*.json ./
RUN npm install --legacy-peer-deps
COPY frontend/ ./
RUN npm run build

# Setup backend
FROM node:18-alpine
WORKDIR /app

# Copia backend
COPY backend/package*.json ./
RUN npm install
COPY backend/ ./

# Copia build frontend nella cartella public del backend
COPY --from=frontend-build /app/frontend/dist ./public

# Crea cartella data se non esiste
RUN mkdir -p data uploads

# Espone porta
EXPOSE 5000

# Comando di avvio
CMD ["node", "src/server.js"]
