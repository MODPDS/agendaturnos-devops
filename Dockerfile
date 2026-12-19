# Imagen del portal AgendaTurnos: sitio estático servido con Nginx.
FROM nginx:alpine

# Versión y commit se inyectan en la ruta de verificación (trazabilidad del despliegue)
ARG APP_VERSION=1.0.0
ARG GIT_SHA=local
LABEL org.opencontainers.image.title="agendaturnos" \
      org.opencontainers.image.version="${APP_VERSION}" \
      org.opencontainers.image.revision="${GIT_SHA}"

# Se elimina el contenido de ejemplo de Nginx y se copia solo el sitio
RUN rm -rf /usr/share/nginx/html/*
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
RUN sed -i "s/__APP_VERSION__/${APP_VERSION}/; s/__GIT_SHA__/${GIT_SHA}/" \
      /usr/share/nginx/html/verificacion.html

EXPOSE 80

# Verificación automatizada: el contenedor es "healthy" solo si la ruta responde
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1/verificacion.html || exit 1
