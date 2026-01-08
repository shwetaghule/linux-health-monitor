FROM nginx:latest
#COPY index.html /usr/share/nginx/html/index.html
RUN apt-get update && apt-get install -y procps
COPY health.sh /health.sh
RUN chmod +x /health.sh
CMD ["/bin/sh", "-c", "/health.sh && nginx -g 'daemon off;'"]
