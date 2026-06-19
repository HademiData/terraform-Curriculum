# Terraform Learning Portfolio

Welcome to my Infrastructure as Code (IaC) learning repository! This repo documents my journey in mastering **Terraform** and **AWS**, transitioning from simple configurations to production-ready architectures.

---

## 🏗️ Projects Index

| Project Name | Description | AWS Services Covered |
| :--- | :--- | :--- |
| **[Project 1: S3 Static Site](./project-1-s3/)** | Hosting a static website on S3. | S3 |
| **[Project 2: EC2 & Networking](./project-2-ec2/)** | Deploying a web server with Security Groups. | EC2, VPC, SG |
| **[Project 3: 3-Tier Architecture](./project-3-3tier/)** | Highly available network with Database/App/Web tiers. | VPC, RDS, ALB, EC2 |

*(Note: Click the links above to see the detailed documentation for each project.)*

---

## 🛠️ Global Setup Requirements

To work with this repository, ensure you have the following installed on your local machine:

1.  **Terraform:** `v1.0` or higher.
2.  **AWS CLI:** Configured with `aws configure`.
3.  **Git:** For version control.

### Authentication
All projects in this repository assume you have an active AWS CLI profile set up. Run the following command before initializing any project:
```bash
aws configure
```
---

## 🚀 How to Use This Repository

1. **Clone the repo:**
   ```bash
   git clone <your-repo-url>
   cd <your-repo-name>
   ```
2. **Navigate to a specific project folder:**
   ```bash
   cd project-1-s3
   ```
3. **Initialize and Deploy:**
   Follow the specific `README.md` inside each project folder to deploy that specific infrastructure.

---

## 🧠 What I'm Learning
* **Lifecycle Management:** Using `terraform init`, `plan`, and `apply` to manage real-world resources.
* **State Management:** Understanding how to use local state vs. remote backends.
* **Modularity:** Breaking down complex infrastructure into reusable, clean modules.
* **Security:** Implementing "Security Groups as Code" and avoiding hardcoded credentials.

---

## 📧 Connect
Feel free to explore the code. If you have any feedback or suggestions on how I can improve my infrastructure patterns, I'd love to hear them!
