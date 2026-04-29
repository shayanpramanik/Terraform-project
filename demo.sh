#!/bin/bash

# Update system
sudo apt-get update -y

# Install Apache and Git
sudo apt-get install -y apache2 git

# Start and enable Apache
sudo systemctl start apache2
sudo systemctl enable apache2

# Go to web root
sudo cd /var/www/html

# Remove default Apache page
sudo rm -f index.html

# Clone your repo into web root
sudo git clone https://github.com/shayanpramanik/multipage_website.git

# Move your index.html to root
sudo mv multipage_website/home/index.html /var/www/html/index.html
