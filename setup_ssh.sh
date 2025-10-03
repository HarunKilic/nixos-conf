#!/bin/sh

# Check if ssh-keygen is installed
if ! command -v ssh-keygen &> /dev/null
then
    echo "ssh-keygen could not be found"
    exit
fi

# Prompt for SSH key name
read -p "Enter the SSH key name (default: id_ed25519): " ssh_key_name
ssh_key_name=${ssh_key_name:-id_ed25519}

# Check if SSH key already exists
if [ ! -f ~/.ssh/$ssh_key_name ]; then
    # Generate SSH key
    echo "Generating SSH key..."
    ssh-keygen -t ed25519 -f ~/.ssh/$ssh_key_name -q -N ""
fi

# Prompt for remote machine details
read -p "Enter the remote username (default: muhaki): " remote_user
remote_user=${remote_user:-muhaki}
read -p "Enter the remote IP address: " remote_ip

# Prompt for machine name
read -p "Enter the machine name: " machine_name

# Remove old host key if it exists
ssh-keygen -R $remote_ip

# Copy SSH key to remote machine
echo "Copying SSH key to remote machine..."
ssh-copy-id -i ~/.ssh/$ssh_key_name.pub $remote_user@$remote_ip

config_file=~/.ssh/config
host_exists=$(grep -E "Host $machine_name" $config_file)

if [ "$host_exists" ]; then
    echo "Host $machine_name already exists in $config_file."
    grep -A 3 -E "Host $machine_name" $config_file
    read -p "Do you want to overwrite it? (Y/n): " overwrite
    if [ "$overwrite" = "n" ]; then
        echo "Skipping configuration update."
        exit
    else
        # Remove existing host configuration
        sed -i "/Host $machine_name/,+3d" $config_file
    fi

cat <<EOL >> ~/.ssh/config

Host $machine_name
    HostName $remote_ip
    User $remote_user
    IdentityFile ~/.ssh/$ssh_key_name
EOL

echo "SSH key generation and configuration complete."