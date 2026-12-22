# techfest-aws-deployment
Automated Tech Fest Website Deployment on AWS
## Project Overview

This project automates the deployment of a university Tech Fest website using Terraform, Ansible and AWS.

Terraform provisions the cloud infrastructure, while Ansible configures Ubuntu web servers and deploys the website. An AWS Application Load Balancer distributes incoming HTTP requests between the servers.

## Technologies Used

- AWS
- Terraform
- Ansible
- Ubuntu 24.04
- Nginx
- GitHub
- Python

## Architecture

The deployment includes:
- Website visitors accessing the application.
- An AWS Application Load Balancer.
- A Target Group connected to two Ubuntu EC2 web servers.
- Nginx running on both servers.
- Terraform managing AWS infrastructure.
- Ansible automating server configuration.
- S3 storing remote Terraform state.

## Network Design

- VPC CIDR: 10.0.0.0/16
- Public subnet 1: 10.0.1.0/24
- Public subnet 2: 10.0.2.0/24
- Two Availability Zones
- One Internet Gateway
- One public route table

## Web Server

Nginx is used to host the static Tech Fest website. Ansible deploys the website template to both EC2 instances. Each server displays its own hostname.

## Security

- SSH access is restricted to the administrator's public IP.
- HTTP is accessible through the load balancer.
- Private SSH keys are not stored in GitHub.
- Terraform state is stored in a private S3 bucket.

## Cost Management

- Two small EC2 instances are used.
- No NAT Gateway is created.
- Project and Environment tags are applied.
- Unused infrastructure is removed after demonstration.

## Extra Feature

A Python script automatically retrieves EC2 public IP addresses from Terraform outputs and generates the Ansible inventory. This avoids manually updating server IP addresses.

## Deployment Instructions

### Initialize Terraform
```bash
cd terraform
terraform init
```

### Validate and deploy
```bash
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

### Generate Ansible inventory
```bash
cd ../ansible
python3 generate_inventory.py
```

### Test connectivity
```bash
ansible all -m ping
```

### Deploy website
```bash
ansible-playbook site.yml
```

### Verify infrastructure
```bash
cd ../terraform
terraform plan
```

### Destroy infrastructure
```bash
terraform destroy
```

## Cost and Resource Cleanup

The EC2 instances, load balancer, VPC and associated project resources should be destroyed after the demonstration. The S3 remote state bucket is retained separately.