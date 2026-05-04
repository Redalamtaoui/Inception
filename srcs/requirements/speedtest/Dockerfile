FROM debian:bullseye

RUN apt-get update && apt-get install -y \
    lighttpd \
    unzip \
    wget \
    && apt-get clean

WORKDIR /var/www/html


RUN wget https://github.com/librespeed/speedtest/archive/refs/heads/master.zip && \
    unzip master.zip && \
    cp -r speedtest-master/* . && \
    rm -rf master.zip speedtest-master

EXPOSE 9001

CMD ["lighttpd", "-D", "-f", "/etc/lighttpd/lighttpd.conf"]
