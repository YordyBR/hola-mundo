# Imagen base
FROM node:18

# Crear la carpeta donde vivirá la app dentro del contenedor
WORKDIR /app

# Copiar package.json y package-lock.json primero
COPY package*.json ./

# Instalar dependencias
RUN npm install

# Copiar el resto del código al contenedor
COPY . .

# Exponer el puerto de tu app (usa el que estés usando, por defecto 3000)
EXPOSE 3000

# Comando para ejecutar la app
CMD ["npm", "start"]
