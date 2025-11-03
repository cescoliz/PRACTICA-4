#!/bin/bash
sudo apt update
sudo apt install nginx mariadb-server php-fpm php-mysql -y
sudo systemctl enable nginx mariadb
sudo systemctl start nginx mariadb
