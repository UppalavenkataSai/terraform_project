# ☁️ Terraform AWS Infrastructure Project

This project uses **Terraform** to provision and manage AWS infrastructure components such as **EC2**, **RDS**, and **S3**.  
It provides an easy and reusable way to deploy a cloud environment with Infrastructure as Code (IaC).

---

## 🏗️ Project Overview

This Terraform project creates the following resources on AWS:

- 🖥️ **EC2 Instance** – A virtual machine running on AWS.
- 🗃️ **RDS Database** – A managed relational database.
- 🪣 **S3 Bucket** – Cloud storage for static assets, backups, or files.
- 🧰 **Variables & Configurations** – Managed through `.tfvars` and `variables.tf`.
- 🌱 **Provider Configuration** – AWS provider setup for Terraform.

---

## 📁 Repository Structure

terraform_project/
├── ec2.tf # EC2 instance configuration
├── rds.tf # RDS database configuration
├── s3.tf # S3 bucket configuration
├── provider.tf # AWS provider and region setup
├── variables.tf # Input variables
├── terraform.tfvars # Variable values
├── terraform.tfstate # Current infrastructure state
├── terraform.tfstate.backup# Backup state file
├── Recording_2025-10-20.mp4# Reference video/demo
└── README.md # Project documentation


## 🧭 Prerequisites

Before you begin, make sure you have the following installed:

- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.0.0`
- [AWS CLI](https://aws.amazon.com/cli/) (configured with valid credentials)
- An active [AWS Account](https://aws.amazon.com/)

---

## ⚙️ Setup Instructions

1. **Clone this repository**
   ```bash
   git clone https://github.com/UppalavenkataSai/terraform_project.git
   cd terraform_project
Initialize Terraform

bash
Copy code
terraform init
Validate the configuration

bash
Copy code
terraform validate
Preview the infrastructure changes

bash
Copy code
terraform plan
Apply the configuration to create resources

bash
Copy code
terraform apply
👉 Type yes when prompted.

(Optional) Destroy the infrastructure

bash
Copy code
terraform destroy



🔐 Variables

All configurable variables are defined in variables.tf and values are stored in terraform.tfvars.

Example terraform.tfvars:

aws_region = "us-east-1"
instance_type = "t2.micro"
db_username = "admin"
db_password = "yourpassword"
bucket_name = "my-terraform-bucket"

🧰 Resources Created

AWS EC2 Instance

AWS RDS Instance

AWS S3 Bucket

You can customize these resources by editing their respective .tf files.

📝 Reference

A reference video demonstrating the setup and usage is included in this repo:

Recording_2025-10-20_225648.mp4
