#!/bin/bash

# Update system
echo "Updating system..."
sudo apt-get update -y

# Install required packages
echo "Installing dependencies..."
sudo apt-get install ca-certificates curl apt-transport-https lsb-release gnupg -y

# Import Microsoft GPG key
echo "Adding Microsoft GPG key..."
curl -sL https://packages.microsoft.com/keys/microsoft.asc | \
    gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/microsoft.gpg > /dev/null

# Add Azure CLI repo
echo "Adding Azure CLI repository..."
AZ_REPO=$(lsb_release -cs)
echo "deb [arch=amd64] https://packages.microsoft.com/repos/azure-cli/ $AZ_REPO main" | \
    sudo tee /etc/apt/sources.list.d/azure-cli.list

# Install Azure CLI
echo "Installing Azure CLI..."
sudo apt-get update -y
sudo apt-get install azure-cli -y

echo "Azure CLI installation completed!"
echo "Run: az login"

