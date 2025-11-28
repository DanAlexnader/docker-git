# --------------------------------------------------------------------------
# ETAPA 1: BUILD (Compilación del Frontend Angular)
# --------------------------------------------------------------------------
FROM node:20-alpine AS builder

WORKDIR /app

# 1. Instalar GIT (necesario para la clonación)
RUN apk update && apk add git

# 2. Clonar tu repositorio de APLICACIÓN ANGULAR
# ¡ESTA ES LA URL CORRECTA QUE DEBES USAR!
RUN git clone https://github.com/DanAlexnader/curso-jueves-dan.git .

# 3. Instalar las dependencias de Node.js
RUN npm install

# 4. Compilar la aplicación para producción
RUN npm run build -- --output-path=/app/dist/browser --configuration production


# --------------------------------------------------------------------------
# ETAPA 2: RUN (Servir con NGINX)
# --------------------------------------------------------------------------
FROM nginx:alpine

# Copia los archivos compilados SÓLO desde la etapa 'builder' 
COPY --from=builder /app/dist/browser /usr/share/nginx/html

# El contenedor expone el puerto 80
EXPOSE 80

# Comando para iniciar NGINX en primer plano
CMD ["nginx", "-g", "daemon off;"]