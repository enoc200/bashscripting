#!/bin/bash

INPUT_FILE="user_details.txt"
CREDENTIALS_FILE="credentials.txt"
LOG_FILE="onboarding.log"

generate_password() {
    openssl rand -base64 12
}

while IFS=',' read -r username email
do
    [ -z "$username" ] && continue

    if id "$username" &>/dev/null
    then
        echo "$(date): User $username already exists" >> "$LOG_FILE"
        continue
    fi

    sudo useradd -m "$username"

    password=$(generate_password)

    echo "$username:$password" | sudo chpasswd

    echo "$username,$password" >> "$CREDENTIALS_FILE"

    echo "$(date): Created user $username" >> "$LOG_FILE"

    # Email credentials (requires mail server)
    echo "Username: $username
Password: $password" | mail -s "Account Created" "$email"

    echo "Created $username"
done < "$INPUT_FILE"

echo "Onboarding completed."