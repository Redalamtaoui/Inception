#install alpine
FROM debian:bullseye

#update  alpine and install  mariadb


RUN apt-get update && apt-get install -y mariadb-server mariadb-client


COPY ./conf/my.cnf /etc/mysql/mariadb.conf.d/my.cnf

COPY  ./tools/script.sh /script.sh

RUN chmod +x /script.sh

EXPOSE 3306

CMD ["/script.sh"]



