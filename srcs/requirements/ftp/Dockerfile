FROM debian:bullseye

RUN apt-get update && apt-get install -y vsftpd 



COPY  ./tools/script.sh /script.sh

RUN chmod +x /script.sh


VOLUME ["/var/www/html"]


EXPOSE 21
EXPOSE 30000-30010



CMD [ "/script.sh" ]

