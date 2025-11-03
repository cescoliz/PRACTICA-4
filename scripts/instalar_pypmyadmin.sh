#!/bin/bash
source .env

sudo apt install phpmyadmin php-mbstring php-zip php-gd php-json php-curl -y

sudo mariadb -e "SET PASSWORD FOR 'root'@'localhost' = PASSWORD('$DB_ROOT_PASS');"
sudo mariadb -e "UPDATE mysql.user SET plugin = 'mysql_native_password' WHERE user='root'; FLUSH PRIVILEGES;"
sudo mariadb -e "CREATE USER '$DB_USER'@'localhost' IDENTIFIED BY '$DB_PASS';"
sudo mariadb -e "GRANT ALL PRIVILEGES ON *.* TO '$DB_USER'@'localhost' WITH GRANT OPTION; FLUSH PRIVILEGES;"

sudo htpasswd -bc /etc/phpmyadmin/.htpasswd admin $DB_PASS
sudo systemctl reload nginx
