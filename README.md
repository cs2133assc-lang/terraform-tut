# Deployment of Flask Backend and Node.js Frontend on AWS

This repository contains Terraform configurations and deployment instructions for three deployment approaches of a Flask backend and Node.js frontend.

---

## Part 1: Single EC2 Instance Deployment

**Objective:** Deploy both Flask and Node.js on a single EC2 instance.

**Folder:** `part1/`

### Steps:
1. Provision a single EC2 instance using Terraform.
2. Install dependencies via `user_data.sh`:
   - Python, pip, Node.js, Git
3. Clone backend and frontend repositories on the instance.
4. Start backend on port `5000` and frontend on port `3000`.
5. Security groups allow inbound traffic on SSH, 5000, and 3000.

**Access:**
- Frontend: `http://<EC2_PUBLIC_IP>:3000`
- Backend: `http://<EC2_PUBLIC_IP>:5000`

---

## Part 2: Separate EC2 Instances

**Objective:** Deploy Flask backend and Node.js frontend on **two separate EC2 instances**.

**Folder:** `part2/`

### Steps:
1. Provision two EC2 instances with Terraform:
   - One for backend
   - One for frontend
2. Configure each instance via `user_data.sh`:
   - Install dependencies
   - Clone respective repo
   - Start the service
3. Configure Security Groups:
   - Allow SSH and respective service ports (backend: 5000, frontend: 3000)

**Access:**
- Frontend: `http://<FRONTEND_EC2_PUBLIC_IP>:3000`
- Backend: `http://<BACKEND_EC2_PUBLIC_IP>:5000`

---

## Part 3: ECS + ECR Deployment (Dockerized)

**Objective:** Deploy Flask and Node.js using **Docker containers**, **ECS Fargate**, **ALB**, and **ECR**.

**Folder:** `part3/`

### Architecture:
- **VPC** with public subnets and Internet Gateway
- **Security Groups**
  - ALB SG allows inbound HTTP (80)
  - ECS SG allows inbound traffic only from ALB
- **ECR** repositories for Flask and Node Docker images
- **ECS Cluster (Fargate)**
  - Two services:
    - Flask backend (port 5000)
    - Node frontend (port 3000)
- **ALB**
  - Routes traffic to respective ECS services

### Terraform Structure:
