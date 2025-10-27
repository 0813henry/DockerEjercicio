# Usar imagen oficial mínima de Node.js Alpine
FROM node:18-alpine

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos de la aplicación
COPY package.json ./
COPY app.js ./

# Instalar dependencias (aunque no hay en este caso)
RUN npm install

# Exponer puerto 8080
EXPOSE 8080

# Definir comando por defecto
CMD ["npm", "start"]