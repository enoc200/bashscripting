#!/bin/bash

LOG_FILE="deployment.log"

echo "===== Infrastructure Setup Started =====" | tee -a $LOG_FILE

# Update packages
echo "Updating packages..." | tee -a $LOG_FILE
sudo apt update && sudo apt upgrade -y

# Install Docker
echo "Installing Docker..." | tee -a $LOG_FILE
sudo apt install docker.io -y

sudo systemctl enable docker
sudo systemctl start docker

# Install Nginx
echo "Installing Nginx..." | tee -a $LOG_FILE
sudo apt install nginx -y

sudo systemctl enable nginx
sudo systemctl start nginx

# Configure Firewall
echo "Configuring Firewall..." | tee -a $LOG_FILE

sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable

# Install Git
echo "Installing Git..." | tee -a $LOG_FILE
sudo apt install git -y

# Clone Repository
echo "Cloning Repository..." | tee -a $LOG_FILE

cd /home/ubuntu || exit

git clone https://github.com/enoc200/myapp.git

# Deploy Application
echo "Deploying Application..." | tee -a $LOG_FILE

cd myapp || exit

# Example Docker deployment
sudo docker build -t myapp .

sudo docker run -d \
    --name myapp \
    -p 3000:3000 \
    myapp

echo "===== Deployment Complete =====" | tee -a $LOG_FILE