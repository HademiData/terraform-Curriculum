# Terraform Static Website on AWS (S3)

This project demonstrates how to provision and host a static website on AWS using **Terraform (Infrastructure as Code)**. It automates the creation of an S3 bucket configured for static website hosting and ensures it is publicly accessible.

---

## 🚀 Architecture
- **AWS S3 Bucket:** Storage for static website files (HTML/CSS/JS).
- **S3 Website Configuration:** Enables the "Static Website Hosting" feature on the bucket.
- **Public Access Configuration:** Adjusts bucket policies to allow public read access.
- **State Management:** Local tracking of infrastructure resources.

---

## 📦 Prerequisites

Before running this project, ensure you have the following installed and configured:

### 1. Local Tools
- **Terraform (>= 1.0):** [Download here](https://developer.hashicorp.com/terraform/downloads).
  - Verify installation: `terraform -version`
- **AWS CLI:** [Install guide](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html).
  - Verify installation: `aws --version`
- **VS Code (Recommended):** Install the **HashiCorp Terraform** extension for syntax highlighting.

### 2. AWS Setup
- **AWS Account:** An active account is required.
- **IAM User:** Create an IAM user with programmatic access and `AmazonS3FullAccess` permissions.
- **Credentials:** Configure your environment:
  ```bash
  aws configure
  ```
  *Enter your AWS Access Key ID, Secret Access Key, preferred region (e.g., `us-east-1`), and output format (e.g., `json`).*

---

## 📁 Project Structure
```text
project-1-s3/
├── .gitignore
├── main.tf
├── outputs.tf
└── README.md
```

---

## ⚙️ Deployment Steps

1. **Clone the Repository**
   ```bash
   git clone <your-repo-url>
   cd project-1-s3
   ```

2. **Initialize Terraform**
   ```bash
   terraform init
   ```

3. **Validate the Plan**
   Review the changes Terraform intends to make:
   ```bash
   terraform plan
   ```

4. **Deploy Infrastructure**
   ```bash
   terraform apply
   ```
   *Type `yes` when prompted to confirm the actions.*

5. **Access Your Site**
   After the deployment finishes, Terraform will output the `website_url`. Copy and paste that URL into your web browser.

---

## 🧠 Core Concepts

### Infrastructure as Code (IaC)
Instead of manually clicking through the AWS Management Console, you define your infrastructure requirements in code. Terraform then interacts with the AWS API to reach that desired state.

### Provider
The `provider "aws"` block tells Terraform which cloud platform to target and identifies the region where resources will be deployed.

### Resource
A `resource` block (e.g., `resource "aws_s3_bucket"`) represents a specific piece of AWS infrastructure that you want Terraform to manage.

### State Management
Terraform saves the current status of your infrastructure in a file named `terraform.tfstate`. 
> ⚠️ **Warning:** Never delete, move, or manually edit this file. It is the "source of truth" for your deployment.

### Dependency Graph
Terraform automatically detects dependencies. For example, it knows that the S3 bucket must be created *before* the website configuration can be attached to it.

---

## 🧹 Cleanup
To remove all provisioned resources and prevent future AWS charges, run:
```bash
terraform destroy
```

---


## 🔐 Security Best Practices
- **Never hardcode credentials:** Use `aws configure` or environment variables (e.g., `AWS_ACCESS_KEY_ID`).
- **Use `.gitignore`:** Always include a `.gitignore` file to prevent sensitive files from being pushed to version control:

**`.gitignore` content:**
```text
.terraform/
*.tfstate
*.tfstate.backup
.terraform.lock.hcl
*.tfvars
```

---

## 📌 Summary of Work
- Setup of a local Terraform workflow on AWS.
- Deployment of a public S3 static website.
- Implementation of standardized IaC project structure.