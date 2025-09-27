#!/bin/bash
set -e

# Update system
apt-get update -y
apt-get upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_16.x | bash -
apt-get install -y nodejs

# -------------------------------
# Node Frontend Setup
# -------------------------------
cd /home/ubuntu
git clone https://github.com/cs2133assc-lang/vert-frontend.git frontend
cd frontend
npm install
nohup npm start > frontend.log 2>&1 &
