# FJWU Tech Fest Automated AWS Deployment

Terraform provisions the VPC, two public subnets across AZs, security group, EC2 instances, and ALB with remote S3 state. Ansible configures Nginx and deploys the Tech Fest page showing each server's hostname.

## Open-Ended Decisions
- **Network:** `10.0.0.0/16` VPC with two public subnets (`10.0.1.0/24`, `10.0.2.0/24`) in separate AZs and an IGW to avoid NAT Gateway costs.
- **Web server & files:** Nginx on Ubuntu, with files in `website/` deployed via Ansible template/copy.
- **Security & cost:** S3 remote state (encrypted), SSH restricted to `/32` IP, `.gitignore` for `.pem` and state/cache, Free Tier `t3.micro`, tags, and `terraform destroy` after the lab.
- **Extra feature:** Ansible role (`ansible/roles/webserver`) and GitHub Actions Terraform validation workflow.
