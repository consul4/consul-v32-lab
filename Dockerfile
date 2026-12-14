FROM busybox@sha256:66a6306db78bf2dbf3487f293aa8d6990d8e506fdffab9cc43fe422becf886e4
WORKDIR /app
COPY www /app/www
RUN chmod 0755 /app/www && chmod 0644 /app/www/index.html /app/www/health.json
EXPOSE 8080
USER 65534:65534
CMD ["httpd","-f","-p","8080","-h","/app/www"]
