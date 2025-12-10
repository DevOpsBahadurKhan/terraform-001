#!/bin/bash

# Exit on error
set -e

# Ensure script runs as root or with sudo
if [ "$EUID" -ne 0 ]; then
    echo "Please run as root: sudo bash setup-modules.sh"
    exit 1
fi

BASE_DIR="modules"
SUB_BASE="env"

echo "📁 Creating module structure..."

mkdir -p $BASE_DIR/vpc
touch $BASE_DIR/vpc/main.tf
touch $BASE_DIR/vpc/variables.tf
touch $BASE_DIR/vpc/output.tf

mkdir -p $BASE_DIR/rds
touch $BASE_DIR/rds/main.tf
touch $BASE_DIR/rds/variables.tf
touch $BASE_DIR/rds/output.tf

mkdir -p $BASE_DIR/ec2
touch $BASE_DIR/ec2/main.tf
touch $BASE_DIR/ec2/variables.tf
touch $BASE_DIR/ec2/output.tf

mkdir -p $BASE_DIR/$SUB_BASE	

mkdir -p $BASE_DIR/$SUB_BASE/DEV
mkdir -p $BASE_DIR/$SUB_BASE/SIT
mkdir -p $BASE_DIR/$SUB_BASE/UAT
mkdir -p $BASE_DIR/$SUB_BASE/PROD


echo "✅ Terraform module folders created successfully!"

