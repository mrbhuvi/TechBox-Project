#!/bin/bash

# Update System

dnf update -y

# Install Nginx

dnf install nginx -y

# Start Nginx

systemctl start nginx

# Enable Nginx

systemctl enable nginx

# Create Custom HTML Page

cat <<EOF > /usr/share/nginx/html/index.html

<!DOCTYPE html>
<html>
<head>
    <title>TechBox Project</title>
</head>
<body>
    <h1>Welcome to TechBox Project!</h1>
    <h2>EC2 Instance Created Using Terraform</h2>
    <p>DevOps Automation Successfully Completed.</p>
</body>
</html>

EOF

systemctl restart nginx