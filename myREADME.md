# 🚀 Multi-Tier Automated Deployment Pipeline (React + MongoDB)

This project demonstrates a production-grade DevOps workflow, automating the entire lifecycle of a multi-container application on **AWS**.

## 🏗️ Architecture & Tech Stack
- **Infrastructure as Code (IaC):** Provisioned AWS EC2 & S3 using **Terraform**.
- **Configuration Management:** Automated server hardening and dependency installation via **Ansible**.
- **Container Orchestration:** Orchestrated React Frontend, MongoDB, and Mongo-Express UI via **Docker Compose**.
- **CI/CD:** Fully automated 4-stage pipeline (Build, Infrastructure, Deploy, Destroy) via **GitLab CI/CD**.

## 🌟 Key Features
- **Remote State:** Terraform state is securely managed in an **AWS S3** bucket.
- **Automated Deployment:** Zero manual setup on AWS; everything is handled by the GitLab Runner.
- **Secure Access:** Configured AWS Security Groups and SSH-based automation.
- **Persistent Storage:** MongoDB data persistence using Docker Volumes.

## 🛠️ How to Use
1. Clone the repository.
2. Configure GitLab CI/CD environment variables (AWS Keys, SSH Private Key).
3. Push changes to the `main` branch to trigger the pipeline.
