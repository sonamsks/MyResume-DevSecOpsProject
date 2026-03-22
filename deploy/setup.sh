#!/bin/bash

# MyResume GCE Setup Script
# This script sets up the MyResume application on GCP GCE Ubuntu instance

set -e

echo "Starting MyResume setup..."

# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Install PostgreSQL
sudo apt install -y postgresql postgresql-contrib

# Start PostgreSQL service
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Create database and user
sudo -u postgres psql -c "CREATE DATABASE myresume;"
sudo -u postgres psql -c "CREATE USER myresume_user WITH PASSWORD 'password';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE myresume TO myresume_user;"

# Create resume table
sudo -u postgres psql -d myresume -c "
CREATE TABLE resume (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    title VARCHAR(255),
    about TEXT,
    experience JSONB,
    skills JSONB
);
"

# Insert sample data
sudo -u postgres psql -d myresume -c "
INSERT INTO resume (name, title, about, experience, skills) VALUES (
    'John Doe',
    'Full Stack Developer',
    'Passionate developer with experience in React, Node.js, and PostgreSQL.',
    '[{\"position\": \"Software Engineer\", \"company\": \"Tech Corp\", \"duration\": \"2020 - Present\", \"description\": \"Developed web applications using modern technologies.\"}]',
    '[\"JavaScript\", \"React\", \"Node.js\", \"PostgreSQL\"]'
);
"

# Install Nginx
sudo apt install -y nginx

# Copy Nginx config
sudo cp myresume-nginx.conf /etc/nginx/sites-available/myresume
sudo ln -s /etc/nginx/sites-available/myresume /etc/nginx/sites-enabled/
sudo rm /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl reload nginx

# Install PM2 for process management
sudo npm install -g pm2

# Clone or copy the project (assuming it's already there)
# For this script, assume the project is in /home/ubuntu/MyResume

cd /home/ubuntu/MyResume

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
npm run build

# Copy built frontend to Nginx
sudo cp -r dist/* /usr/share/nginx/html/

# Start backend with PM2
cd ../backend
pm2 start src/index.js --name myresume-backend
pm2 save
pm2 startup

echo "MyResume setup complete!"
echo "Frontend: http://your-gce-ip"
echo "Backend API: http://your-gce-ip:3000/api/resume"