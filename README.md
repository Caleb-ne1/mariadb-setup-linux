# MariaDB Setup for Linux

![MariaDB](https://imgs.search.brave.com/jPk2uE-9G2UxLQdp4dlzCoivSqdJBMWkZdMy23ggMvA/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9hc3Nl/dHMuc3RpY2twbmcu/Y29tL3RodW1icy82/MmRlYjE5M2ZmM2M2/ZTRiOGI1ZGU4Y2Eu/cG5n)

**MariaDB Setup for Linux** is an easy-to-use installer for Debian/Ubuntu-based systems. It automates the installation and initial configuration of MariaDB, including optional database and user creation.

---

## Features

- Installs **MariaDB server and client** on Debian/Ubuntu hosts.  
- Interactive **password prompt** for root user.  
- Optionally creates a **database and user**.  
- Optionally configures **remote access**.  
- Works on **Ubuntu/Debian hosts** without requiring containers or VMs.  
- Lightweight **one-command installer**.

---

## Requirements

- A **Debian/Ubuntu-based OS**  
- Internet access for downloading packages and scripts  
- `sudo` privileges

---

## Installation

### 1. Run the bootstrap script (one command):

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Caleb-ne1/mariadb-setup-linux/main/install.sh)

```

This script will:

- Download the main installer (mariadb-installer.sh)

- Make it executable

- Run it automatically

---

### 2. Follow the interactive prompts

- Set a MariaDB root password

- Optionally create a database and user

- Optionally enable remote access

## Manual Installation

### 1. clone and run:

```bash
git clone https://github.com/Caleb-ne1/mariadb-setup-linux.git
cd mariadb-setup-linux
sudo bash mariadb-installer.sh
```

### 2. Access MariaDB

Once installed:

```bash
mysql -u root -p
```
