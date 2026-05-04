FROM debian:bullseye

#update  alpine and install  mariadb


RUN apt-get update && apt-get install -y lighttpd



RUN mkdir -p /var/www/html

COPY  ./index/index.html /var/www/html/index.html


EXPOSE 9002

CMD ["lighttpd", "-D", "-f", "/etc/lighttpd/lighttpd.conf"]



