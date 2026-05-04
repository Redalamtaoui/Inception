#install alpine
#install alpine
FROM debian:bullseye

#update  alpine and install  mariadb


RUN apt-get update && apt-get install -y php php-cli php-mysql php-curl php-zip php-mbstring wget


COPY  ./tools/script.sh /script.sh

RUN chmod +x /script.sh

EXPOSE 8080


CMD ["/script.sh"]



