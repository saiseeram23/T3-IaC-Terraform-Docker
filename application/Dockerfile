FROM nginx:alpine

LABEL maintainer="DevOps Team"
LABEL application="Terraform Docker Project"
LABEL version="1.0"

COPY html/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]