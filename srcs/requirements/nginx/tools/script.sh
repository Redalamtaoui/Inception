#!/bin/bash
rm -rf /etc/nginx/sites-available/default
rm -rf /etc/nginx/sites-enabled/default
ln -s /etc/nginx/sites-available/$DM_NAME /etc/nginx/sites-enabled/



sed -i "s|ssl_certificate .*;|ssl_certificate $SELF_CRT_PATH;|" /etc/nginx/sites-available/rlamtaou.42.fr
sed -i "s|ssl_certificate_key .*;|ssl_certificate_key $SELF_KEY_PATH;|" /etc/nginx/sites-available/rlamtaou.42.fr


openssl req -x509 -nodes -days 365 \
  -newkey rsa:2048 \
  -keyout $SELF_KEY_PATH \
  -out $SELF_CRT_PATH \
  -subj "/CN=$DM_NAME"



exec nginx -g 'daemon off;'
