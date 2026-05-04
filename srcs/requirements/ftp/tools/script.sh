#!/bin/bash

mkdir -p /var/run/vsftpd/empty


echo "listen=YES" > /etc/vsftpd.conf && \
echo "anonymous_enable=NO" >> /etc/vsftpd.conf && \
echo "local_enable=YES" >> /etc/vsftpd.conf && \
echo "write_enable=YES" >> /etc/vsftpd.conf && \
echo "chroot_local_user=YES" >> /etc/vsftpd.conf && \
echo "pasv_min_port=30000" >> /etc/vsftpd.conf && \
echo "pasv_max_port=30010" >> /etc/vsftpd.conf && \
echo "allow_writeable_chroot=YES" >> /etc/vsftpd.conf && \
echo "local_root=/var/www/html" >> /etc/vsftpd.conf  

useradd -m $USER_FTP

echo "$USER_FTP:$PASS_FTP" | chpasswd

usermod -aG www-data $USER_FTP

exec vsftpd /etc/vsftpd.conf