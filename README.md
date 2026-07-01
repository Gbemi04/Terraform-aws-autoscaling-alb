# AWS Auto Scaling Infrastructure with Terraform

## Project Overview

This project provisions a highly available and scalable web application infrastructure on AWS using Terraform. It deploys a custom Virtual Private Cloud (VPC), public and private subnets across multiple Availability Zones, an Application Load Balancer (ALB), an Auto Scaling Group (ASG), IAM roles, security groups, and EC2 instances running Apache.

The infrastructure is designed to automatically scale based on CPU utilization while distributing incoming traffic across healthy instances to improve availability and fault tolerance.

---

## Architecture

```mermaid
flowchart TD

User((User))

ALB[Application Load Balancer]

TG[Target Group]

ASG[Auto Scaling Group]

EC2A[EC2 Instance AZ-A]

EC2B[EC2 Instance AZ-B]

User --> ALB
ALB --> TG
TG --> ASG
ASG --> EC2A
ASG --> EC2B
```

---

## AWS Services Used

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- Route Tables
- Security Groups
- IAM Roles
- IAM Instance Profile
- EC2 Launch Template
- Auto Scaling Group
- Application Load Balancer
- Target Group
- CloudWatch Metrics
- AWS Systems Manager Session Manager

---

## Features

- Infrastructure as Code using Terraform
- Multi-AZ architecture
- Application Load Balancer
- Auto Scaling based on CPU utilization
- Launch Template for consistent instance provisioning
- IAM Role attached to EC2 instances
- Secure Security Groups
- Apache installed automatically using User Data
- Session Manager access without SSH keys
- Outputs for Load Balancer DNS and Auto Scaling resources

---

## Project Structure

```
.
├── provider.tf
├── networking.tf
├── security.tf
├── iam.tf
├── launch-template.tf
├── alb.tf
├── autoscaling.tf
├── outputs.tf
├── README.md
└── LICENSE
```

---

## Deployment

Initialize Terraform

```bash
terraform init
```

Validate the configuration

```bash
terraform validate
```

Review the execution plan

```bash
terraform plan
```

Deploy the infrastructure

```bash
terraform apply
```

Destroy all AWS resources

```bash
terraform destroy
```

---

## Security

This project follows several AWS security best practices.

- Security Groups restrict unnecessary traffic.
- EC2 instances are deployed in private subnets.
- Application traffic flows through the Application Load Balancer.
- IAM Roles are used instead of storing AWS credentials on EC2 instances.
- Session Manager provides secure administrative access without opening SSH to the internet.
- Terraform state files are excluded from version control.

---

## Auto Scaling Demonstration

The infrastructure was validated by generating CPU load on an EC2 instance using the Linux **stress** utility.

Example command:

```bash
sudo apt install stress -y
stress --cpu 4 --timeout 300
```

During testing:

- CloudWatch detected increased CPU utilization.
- The Auto Scaling policy launched an additional EC2 instance.
- The new instance automatically registered with the Target Group.
- Both instances became healthy behind the Application Load Balancer.
- Incoming traffic continued to be distributed successfully across healthy instances.

---

## Validation

The deployment was verified using the AWS Management Console.

Successful validation included:

- Application Load Balancer in Active state
- Target Group reporting healthy instances
- Auto Scaling Group launching new EC2 instances
- Apache web server accessible through the ALB DNS name
- Session Manager connectivity confirmed
- Automatic scaling triggered by CPU utilization

---

## Skills Demonstrated

- Terraform
- Infrastructure as Code (IaC)
- AWS Networking
- Amazon EC2
- Amazon VPC
- Auto Scaling
- Application Load Balancer
- IAM
- CloudWatch
- Linux Administration
- Bash Scripting
- High Availability Architecture
- Infrastructure Automation

---

## Future Improvements

Potential enhancements include:

- HTTPS using AWS Certificate Manager
- Route 53 custom domain integration
- NAT Gateway for private subnet internet access
- Remote Terraform state using Amazon S3
- DynamoDB state locking
- CI/CD deployment using GitHub Actions
- Monitoring dashboards using Amazon CloudWatch

---

## License

This project is licensed under the MIT License.