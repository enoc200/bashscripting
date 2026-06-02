#!/bin/bash

# =====================================
# DevOps Menu Driven Tool
# =====================================

# Function to check CPU usage
check_cpu() {
    echo "========================="
    echo "CPU Usage"
    echo "========================="
    top -bn1 | grep "Cpu(s)"
    echo
}

# Function to check RAM usage
check_ram() {
    echo "========================="
    echo "Memory Usage"
    echo "========================="
    free -h
    echo
}

# Function to restart nginx
restart_nginx() {
    echo "Restarting Nginx..."
    
    sudo systemctl restart nginx

    if [ $? -eq 0 ]; then
        echo "Nginx restarted successfully."
    else
        echo "Failed to restart Nginx."
    fi
    echo
}

# Function to backup logs
backup_logs() {
    backup_dir="$HOME/log_backups"
    timestamp=$(date +%Y%m%d_%H%M%S)

    mkdir -p "$backup_dir"

    sudo tar -czf "$backup_dir/logs_backup_$timestamp.tar.gz" /var/log 2>/dev/null

    if [ $? -eq 0 ]; then
        echo "Logs backed up successfully."
        echo "Backup saved at:"
        echo "$backup_dir/logs_backup_$timestamp.tar.gz"
    else
        echo "Backup failed."
    fi
    echo
}

# Main Menu
while true
do
    echo "================================="
    echo "      DEVOPS ADMIN TOOL"
    echo "================================="
    echo "1. Check CPU"
    echo "2. Check RAM"
    echo "3. Restart Nginx"
    echo "4. Backup Logs"
    echo "5. Exit"
    echo "================================="

    read -p "Enter your choice: " choice

    case $choice in
        1)
            check_cpu
            ;;
        2)
            check_ram
            ;;
        3)
            restart_nginx
            ;;
        4)
            backup_logs
            ;;
        5)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid option. Please try again."
            ;;
    esac

    read -p "Press Enter to continue..."
done