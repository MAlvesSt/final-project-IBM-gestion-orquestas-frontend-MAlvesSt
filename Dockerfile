# Stage 1: Build (Se queda exactamente igual)
FROM node:16-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install --legacy-peer-deps
COPY . .
RUN npm run build

# Stage 2: Run (Modificado usando la versión unprivileged de Nginx)
FROM nginxinc/nginx-unprivileged:stable-alpine

# Copiamos el build estático a la ruta de esta nueva imagen
COPY --from=build /app/dist /usr/share/nginx/html

# Copiamos tu configuración (Asegúrate de que dentro de tu 'nginx.conf' el puerto sea el 8080)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# IMPORTANTE: Cambiamos al puerto 8080 (el puerto por defecto sin privilegios)
EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]