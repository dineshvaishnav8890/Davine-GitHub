
#!/bin/bash

# User and Directory Management Script

echo "======================================"
echo "   USER AND DIRECTORY MANAGEMENT"
echo "======================================"

# Ask for username
read -p "Enter new username: " USERNAME

# Validate username
if [[ ! "$USERNAME" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
    echo "Error: Invalid username!"
    exit 1
fi

# Check if user already exists
if id "$USERNAME" &>/dev/null; then
    echo "User $USERNAME already exists!"
    exit 1
fi

# Create Linux user
sudo useradd -m -s /bin/bash "$USERNAME"

if [ $? -ne 0 ]; then
    echo "User creation failed!"
    exit 1
fi

echo "User $USERNAME created successfully!"

# Set user password
sudo passwd "$USERNAME"

# Get primary group
PRIMARY_GROUP=$(id -gn "$USERNAME")

# Create project directories
sudo install -d -o "$USERNAME" -g "$PRIMARY_GROUP" -m 755 \
    "/home/$USERNAME/DevOps-Projects" \
    "/home/$USERNAME/DevOps-Projects/Scripts" \
    "/home/$USERNAME/DevOps-Projects/Backups" \
    "/home/$USERNAME/DevOps-Projects/Logs"

echo "Directories created successfully!"

echo ""
echo "User Information:"
id "$USERNAME"

echo ""
echo "Directory Structure:"
ls -la "/home/$USERNAME/DevOps-Projects"

echo ""
echo "======================================"
echo " USER AND DIRECTORY SETUP COMPLETED"
echo "======================================"
