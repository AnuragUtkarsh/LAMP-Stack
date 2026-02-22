#!/bin/bash

echo "Installing Apache..."
sudo dnf install httpd -y
sudo systemctl enable --now httpd

echo "Installing MariaDB..."
sudo dnf install mariadb-server -y
sudo systemctl enable --now mariadb

echo "Installing PHP..."
sudo dnf install php php-mysqlnd php-fpm php-cli -y
sudo systemctl restart httpd

echo "Opening firewall..."
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload

echo "LAMP Stack Installed Successfully!"
