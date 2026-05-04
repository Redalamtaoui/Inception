#!/bin/bash


wget https://wordpress.org/latest.zip
unzip latest.zip
rm -rf index.html
mv wordpress/* /var/www/html/

sleep 5;
cat /var/www/html/wp-config-sample.php \
  | sed "s/database_name_here/$DB_NAME/g" \
  | sed "s/username_here/$DB_USER_NAME/g" \
  | sed "s/password_here/$DB_USER_PASS/g" \
  | sed "s/localhost/mariadb:3306/g" \
  > /var/www/html/wp-config.php

sed -i '/\/\* That'\''s all, stop editing! Happy publishing. \*\//i \
define('\''WP_REDIS_HOST'\'', '\''redis'\'');\
define('\''WP_REDIS_PORT'\'', 6379);\
define('\''WP_CACHE'\'', true);\
' /var/www/html/wp-config.php

wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp
sleep 5;

wp core install --url=$DM_NAME --title=$DM_NAME  --admin_user=$ADMIN_USER --admin_password=$ADMIN_PASS --admin_email=$ADMIN_EMAIL --allow-root --path=/var/www/html/
wp option update siteurl https://$DM_NAME --allow-root --path=/var/www/html/

wp user create $USER_USER $USER_EMAIL --role=$USER_ROLE --user_pass=$USER_PASS --display_name="$USER_USER" --allow-root --path=/var/www/html/ 

wp plugin install redis-cache --activate --allow-root --path=/var/www/html/


chown -R www-data:www-data /var/www/html
chmod -R 775 /var/www/html/
chmod -R 775 /var/www/html/wp-content
wp redis enable --allow-root --path=/var/www/html/

mkdir -p /run/php

sed -i 's/^listen =.*/listen = 9000/' /etc/php/7.4/fpm/pool.d/www.conf




exec php-fpm7.4 -F

