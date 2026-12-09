   FROM nginx:alpine
   LABEL maintainer="diovanilecilien@gmail.com"\
         description="serveur nginx pour un site statique"
   RUN  rm -rf /usr/share/nginx/html/*
   COPY . /usr/share/nginx/html/
   EXPOSE 80
  ENTRYPOINT ["/usr/sbin/nginx", "-g", "daemon off;"]