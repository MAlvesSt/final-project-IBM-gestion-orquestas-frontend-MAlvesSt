# DOCKERFILE MULTISTAGE - Frontend

# Stage 1: Build -----------------------------
FROM node:16-alpine AS build
WORKDIR /app
COPY package*.json ./
# Optimización: instala dependencias antes
RUN npm install --legacy-peer-deps
COPY . .
# Genera los archivos de producción
RUN npm run build

# Stage 2: Run -----------------------------
FROM nginx:stable-alpine
# Copiamos el build estático a la carpeta Nginx por defecto
COPY --from=build /app/dist /usr/share/nginx/html
# Copiamos la configuración personalizada de Nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Exponemos el puerto 80 para servir la aplicación
EXPOSE 80
# Comando para ejecutar Nginx 
CMD ["nginx", "-g", "daemon off;"]