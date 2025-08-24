# Imagen base ligera de Node
FROM node:20-alpine

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar manifestos de npm e instalar solo prod deps
COPY package*.json ./
RUN npm ci --omit=dev

# Copiar el resto del código
COPY . .

# Exponer puerto
EXPOSE 3000

# Comando de arranque
CMD ["node", "src/index.js"]
