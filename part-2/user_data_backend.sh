#!/bin/bash
set -e

# Update system
apt-get update -y
apt-get upgrade -y

# Install Python, pip, git, curl
apt-get install -y python3 python3-pip git curl

# -------------------------------
# Flask Backend Setup
# -------------------------------
cd /home/ubuntu
git clone https://github.com/cs2133assc-lang/vert-backend.git backend
cd backend
pip3 install -r requirements.txt
nohup python3 app.py > backend.log 2>&1 &
