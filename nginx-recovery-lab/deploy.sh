#!/bin/bash

APP_DIR="/home/enock/bashscripting/nginx-recovery-lab/myapp
"
SERVICE_NAME="nginx"

echo "Starting deployment..."

cd $APP_DIR

echo "Pulling latest code..."
git pull origin main

echo "Clearing cache..."
rm -rf cache/*

echo "Restarting application..."
sudo systemctl restart $SERVICE_NAME

echo "Checking service health..."

if systemctl is-active --quiet $SERVICE_NAME
then
    echo "Deployment successful"
else
    echo "Deployment failed"
fi