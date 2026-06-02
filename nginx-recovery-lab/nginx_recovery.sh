#!/bin/bash

LOGFILE="nginx_recovery.log"

if systemctl is-active --quiet nginx
then
    echo "Nginx is running"
else
    echo "Nginx is down"

    sudo systemctl restart nginx

    echo "$(date) - Nginx was down and restarted" >> $LOGFILE

    echo "ALERT: Nginx crashed and was restarted"
fi