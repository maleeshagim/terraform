#!/bin/bash
apt-get update -y
apt-get install -y apache2
systemctl enable --now apache2
echo "<h1>Hello from Terraform</h1>" > /var/www/html/index.html