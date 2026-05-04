#!/bin/bash

mkdir -p /adminer


wget https://www.adminer.org/latest.php -O /adminer/adminer.php


exec php -S 0.0.0.0:8080 -t /adminer