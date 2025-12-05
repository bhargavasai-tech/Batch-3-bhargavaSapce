#!/bin/bash

# Taking input from user
read -p "Enter Username for database: " dbuser
read -p "Enter Password for database: " dbpasswd

echo "--- Setting up MySQL, please wait ---"

# Update system
sudo dnf update -y

# Install MySQL server
sudo dnf install mysql-server -y

# Start & enable MySQL service
sudo systemctl start mysqld
sudo systemctl enable mysqld

# Create MySQL user
sudo mysql -e "CREATE USER IF NOT EXISTS '$dbuser'@'%' IDENTIFIED BY '$dbpasswd';"

# Grant privileges
sudo mysql -e "GRANT ALL PRIVILEGES ON *.* TO '$dbuser'@'%' WITH GRANT OPTION;"
sudo mysql -e "FLUSH PRIVILEGES;"

echo "------- Everything done successfully -------"

