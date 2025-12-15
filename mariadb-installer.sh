#!/bin/bash
set -e

# functions
info()    { echo -e "\033[1;34m[INFO]\033[0m $1"; }
success() { echo -e "\033[1;32m[✔]\033[0m $1"; }
warn()    { echo -e "\033[1;33m[⚠]\033[0m $1"; }
error()   { echo -e "\033[1;31m[✖]\033[0m $1"; exit 1; }

# Check OS
if ! grep -Eqi "debian|ubuntu" /etc/os-release; then
    error "This script only supports Debian/Ubuntu-based systems."
fi

info "Updating package lists..."
sudo apt-get update -y

info "Installing MariaDB server..."
sudo apt-get install -y mariadb-server mariadb-client

# Enable and start MariaDB
sudo systemctl enable mariadb
sudo systemctl start mariadb
success "MariaDB server installed and running."

# Ask for root password
ROOT_PASS=$(whiptail --passwordbox "Enter MariaDB root password:" 8 60 3>&1 1>&2 2>&3)

# Secure installation
info "Securing MariaDB..."
sudo mysql <<EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '$ROOT_PASS';
DELETE FROM mysql.user WHERE User='';
DROP DATABASE IF EXISTS test;
FLUSH PRIVILEGES;
EOF

success "MariaDB root password set and installation secured."

# Create a database and user
DB_NAME=$(whiptail --inputbox "Enter database name to create (leave empty to skip):" 8 60 3>&1 1>&2 2>&3)
if [ -n "$DB_NAME" ]; then
    DB_USER=$(whiptail --inputbox "Enter database user:" 8 60 3>&1 1>&2 2>&3)
    DB_PASS=$(whiptail --passwordbox "Enter password for $DB_USER:" 8 60 3>&1 1>&2 2>&3)
    info "Creating database and user..."
    sudo mysql <<EOF
CREATE DATABASE $DB_NAME;
CREATE USER '$DB_USER'@'%' IDENTIFIED BY '$DB_PASS';
GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%';
FLUSH PRIVILEGES;
EOF
    success "Database $DB_NAME and user $DB_USER created."
fi

# configure MariaDB for remote access (optional)
if whiptail --yesno "Do you want to allow remote access to MariaDB?" 8 60; then
    info "Allowing remote connections..."
    sudo sed -i "s/^bind-address.*/bind-address = 0.0.0.0/" /etc/mysql/mariadb.conf.d/50-server.cnf
    sudo systemctl restart mariadb
    success "MariaDB now listens on all interfaces."
fi

# final message
IP_ADDR=$(hostname -I | awk '{print $1}')
whiptail --msgbox "MariaDB installation complete!\n\nRoot password: $ROOT_PASS\nIP address: $IP_ADDR\n\nUse your database and user as configured." 12 60
echo -e "\033[1;32m[✔] MariaDB setup complete. Connect with: mysql -h $IP_ADDR -u <user> -p\033[0m"
