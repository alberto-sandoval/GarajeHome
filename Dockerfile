# pieza-frontend/Dockerfile

# Etapa 1: Build de Angular
FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production   # ci es más reproducible que install
COPY . .
ARG API_URL
ENV API_URL=$API_URL
RUN npm run build -- --configuration=production

# Etapa 2: Nginx para servir el build
FROM nginx:alpine
# Eliminar config default de Nginx
RUN rm /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist/pieza-frontend/browser /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]