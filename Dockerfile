FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/* /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
RUN printf 'server {\n    listen 3000;\n    server_name localhost;\n    root /usr/share/nginx/html;\n    index index.html;\n    location / {\n        try_files $uri $uri/ /index.html;\n    }\n}\n' > /etc/nginx/conf.d/dukaandost.conf
EXPOSE 3000
CMD ["nginx", "-g", "daemon off;"]
