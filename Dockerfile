# Imagen base: Nginx ligero
FROM nginx:alpine

# Elimina la página por defecto de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copia todo el proyecto al directorio público de Nginx
COPY adminhmd-1.0.0/ /usr/share/nginx/html/

# Configuración de Nginx para Render (escucha en el puerto $PORT)
RUN printf 'server {\n\
    listen ${PORT:-80};\n\
    root /usr/share/nginx/html;\n\
    index html/mascotas.html;\n\
\n\
    location / {\n\
        try_files $uri $uri/ /html/mascotas.html;\n\
    }\n\
}\n' > /etc/nginx/conf.d/default.conf

# Script de inicio: reemplaza $PORT en la config y arranca Nginx
CMD sh -c "sed -i \"s/\\\${PORT:-80}/${PORT:-80}/\" /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"
