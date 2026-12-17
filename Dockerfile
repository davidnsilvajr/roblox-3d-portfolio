FROM nginx:alpine

# Configura Nginx com MIME type correto para .glb (model/gltf-binary) e cache estático
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia o portfólio 3D estático (HTML + renders + modelos .glb)
COPY index.html /usr/share/nginx/html/index.html
COPY renders /usr/share/nginx/html/renders
COPY glb /usr/share/nginx/html/glb

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
