# AWS PEM Permission Fix

This project fixes AWS EC2 PEM key permission.

## Usage

chmod +x pem_permission.sh

./pem_permission.sh your-key.pem

## Required Permission

AWS requires PEM file permission:

chmod 400 key.pem
