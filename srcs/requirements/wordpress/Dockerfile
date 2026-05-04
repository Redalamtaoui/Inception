FROM debian:bullseye

RUN  apt-get -y update  && apt-get -y install wget curl php php-fpm   php-mysql php-mbstring php-bcmath php-zip php-gd php-curl php-xml unzip  redis-tools



COPY ./tools/script.sh /script.sh


RUN chmod +x /script.sh 

VOLUME [ "/var/www/html/" ]

EXPOSE 443

CMD [ "/script.sh" ]








