# Multi-Tier Web Application

A production-grade multi-tier web application deployed on AWS using Terraform. The infrastructure follows security best practices with a fully automated setup across three tiers: frontend, backend, and database.

## Architecture

```
CloudFront → S3 (frontend)
     ↓
ALB - Application Load Balancer (public subnets)
     ↓
EC2 nginx - Auto Scaling Group (private subnets)
     ↓
RDS PostgreSQL Multi-AZ (private subnets)
```

### Components

| Service | Purpose |
|---|---|
| CloudFront + S3 | Serves static frontend files globally via edge locations |
| Application Load Balancer | Single public entry point, distributes traffic across EC2 instances |
| EC2 Auto Scaling Group | Nginx app servers, scales between 1-3 instances based on demand |
| RDS PostgreSQL Multi-AZ | Database with automatic failover to standby in second AZ |
| NAT Gateway | Allows private EC2 instances to reach internet for software updates |
| VPC + Subnets | Isolated network with public subnets for ALB and private subnets for EC2/RDS |

### Security

- EC2 instances are in private subnets — not accessible from the internet
- Security groups enforce least privilege: ALB → EC2 → RDS only
- S3 bucket is fully private, accessible only through CloudFront via OAC
- RDS is not publicly accessible, only reachable from EC2 instances
- All data encrypted at rest

## Prerequisites

- AWS CLI configured with appropriate permissions
- Terraform installed (v1.0+)
- An AWS account

## Deployment

1. Clone the repository
   ```bash
   git clone <your-repo-url>
   cd terraform5
   ```

2. Initialize Terraform
   ```bash
   terraform init
   ```

3. Review the plan
   ```bash
   terraform plan -var="db_password=YourPassword"
   ```

4. Deploy
   ```bash
   terraform apply -var="db_password=YourPassword"
   ```

5. After deployment, Terraform outputs the URLs:
   - `alb_dns_name` — backend entry point
   - `cloudfront_domain` — frontend URL
   - `frontend_bucket_name` — S3 bucket to upload frontend files to

## Tear Down

To destroy all infrastructure and avoid ongoing AWS costs:

```bash
terraform destroy -var="db_password=YourPassword"
```

## Key Concepts Demonstrated

- Infrastructure as Code with Terraform
- Network segmentation with public and private subnets
- Defense in depth with layered security groups
- High availability with Multi-AZ RDS and multi-AZ Auto Scaling
- CDN and edge caching with CloudFront
- Secure S3 access with Origin Access Control
