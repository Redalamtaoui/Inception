#install alpine
FROM debian:bullseye



RUN apt-get update && apt-get install -y nginx openssl ca-certificates && update-ca-certificates


COPY ./conf/rlamtaou.42.fr  /etc/nginx/sites-available/rlamtaou.42.fr

COPY  ./tools/script.sh /script.sh

RUN chmod +x /script.sh

EXPOSE 443



VOLUME [ "/var/www/html/" ]


CMD ["/script.sh"]


