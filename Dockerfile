# Etapa 1: compilar frontend con Node 22 (requerido por Vite 8 y camera-controls)
FROM node:22-slim AS frontend-builder

WORKDIR /app/frontend

COPY frontend/package.json frontend/package-lock.json ./
RUN npm ci --include=dev --no-audit --no-fund

COPY frontend/ ./
RUN npm run build

# Etapa 2: imagen de producción con backend + dist del frontend
FROM node:22-slim

WORKDIR /app/backend

COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund

COPY backend/ ./
COPY --from=frontend-builder /app/frontend/dist /app/frontend/dist

# Crear directorio para archivos subidos
RUN mkdir -p /app/backend/uploads/original

ENV NODE_ENV=production
ENV PORT=3000

EXPOSE 3000

CMD ["node", "server.js"]
