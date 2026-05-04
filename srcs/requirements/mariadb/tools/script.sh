#!/bin/bash

mkdir -p /run/mysqld

mysqld &

chown mysql:mysql /run/mysqld
sleep 5

mysql -e "CREATE DATABASE $DB_NAME;"
mysql -e "CREATE USER '$DB_USER_NAME'@'%' IDENTIFIED BY '$DB_USER_PASS';"
mysql -e "GRANT ALL PRIVILEGES ON db.* TO '$DB_USER_NAME'@'%';"
mysql -e "FLUSH PRIVILEGES";

mysqladmin shutdown



exec mysqld --console





