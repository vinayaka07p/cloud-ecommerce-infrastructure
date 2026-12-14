# Cloud-Based E-Commerce Infrastructure Deployment (AWS)

A modular, multi-tier e-commerce cloud infrastructure designed, provisioned, and documented on **Amazon Web Services (AWS)** in the **Asia Pacific (`ap-southeast-2`, Sydney)** region. The architecture emphasizes high availability across multiple Availability Zones, network isolation, elastic compute scaling, managed relational storage, least-privilege IAM security, automated monitoring, disaster recovery, and Infrastructure as Code (Terraform).

---

## Architecture Overview

![Cloud-Based E-Commerce Infrastructure Architecture](Architecture/ecommerce-architecture-diagram.png)

### Key Architectural Components
* **Networking (`ecommerce-vpc`, `10.0.0.0/16`):** Multi-AZ Virtual Private Cloud across `ap-southeast-2a` and `ap-southeast-2c` with public subnets (`10.0.1.0/24`, `10.0.2.0/24`), private subnets (`10.0.11.0/24`, `10.0.12.0/24`), an Internet Gateway, route tables, and layered Security Groups.
* **Load Balancing & Auto Scaling:** Internet-facing **Application Load Balancer (ALB)** distributing HTTP traffic across an **EC2 Auto Scaling Group** of Linux web/application instances (`t3.micro`) spanning two Availability Zones.
* **Database & Object Storage:** **Amazon RDS for MySQL** (`db.t3.micro`, 20 GB `gp2`) isolated in private subnets for structured transactional/catalog data, paired with **Amazon S3** (versioning enabled) for product images and static assets.
* **Security & IAM:** Least-privilege IAM roles and policies, tier-restricted Security Groups, encrypted storage, and private subnet isolation for backend data stores.
* **Monitoring & Disaster Recovery:** **Amazon CloudWatch** dashboards, logs, and alarms for operational visibility, alongside EC2 snapshots, automated RDS backups, S3 versioning, and a documented recovery strategy.

---

## Repository Structure

```text
├── Architecture/
│   └── ecommerce-architecture-diagram.png   # Final AWS multi-AZ e-commerce architecture diagram
├── Documentation/
│   ├── E-Commerce-Architecture-Report.pdf   # 4-page architecture, security, and cost analysis report
│   └── Disaster-Recovery-Plan.md            # Backup, RTO/RPO, and failover recovery procedures
├── Screenshots/
│   ├── 01-vpc.png                           # Custom VPC configuration
│   ├── 02-subnets.png                       # Public and private subnets across AZs
│   ├── 03-security-groups.png               # Tiered firewall and ingress rules
│   ├── 04-ec2-instance.png                  # Web server EC2 instance verification
│   ├── 05-ecommerce-live-site.png           # Live e-commerce application verification
│   ├── 06-alb.png                           # Application Load Balancer setup
│   ├── 07-autoscaling-group.png             # Auto Scaling Group configuration
│   ├── 08-alb-live-site.png                 # Application served via ALB DNS endpoint
│   ├── 09-s3-bucket.png                     # S3 bucket for product assets
│   ├── 10-rds-database.png                  # Managed RDS MySQL instance
│   ├── 11-iam-security.png                  # IAM users and security controls
│   ├── 11b-iam-roles.png                    # IAM roles and least-privilege policies
│   ├── 12-cloudwatch-dashboard.png          # CloudWatch monitoring dashboard
│   ├── 12b-cloudwatch-alarm.png             # CloudWatch alarm configuration
│   ├── 13-ec2-snapshots.png                 # EC2 snapshot backup evidence
│   ├── 13b-rds-backups.png                  # RDS automated backup verification
│   ├── 13c-s3-versioning.png                # S3 object versioning verification
│   ├── 14-terraform-plan.png                # Terraform execution plan output
│   ├── 15-pricing-calculator.png            # AWS Pricing Calculator monthly summary
│   └── 15-pricing-calculator-breakdown.png  # Service-by-service cost breakdown
├── Scripts/
│   └── index.html                           # E-commerce storefront web page
├── Terraform/
│   ├── providers.tf                         # AWS provider & region configuration (ap-southeast-2)
│   ├── variables.tf                         # Input variables for network, compute, and DB resources
│   ├── vpc.tf                               # VPC, subnets, Internet Gateway, and route tables
│   ├── security_groups.tf                   # ALB, EC2, and RDS security groups
│   ├── compute_alb_asg.tf                   # Launch template, ALB, target group, and Auto Scaling Group
│   ├── storage_rds.tf                       # S3 bucket and RDS MySQL database definitions
│   └── outputs.tf                           # Output values (ALB DNS name, VPC ID, RDS endpoint)
└── .gitignore


## Infrastructure as Code (Terraform)

To preview the infrastructure plan locally using Terraform:

```bash
cd Terraform
terraform init
terraform validate
terraform plan
```

*(Note: Review variables in `Terraform/variables.tf` and tear down lab resources with `terraform destroy` after testing to avoid ongoing AWS charges.)*

---

## Estimated Monthly Cost (`ap-southeast-2`)

Modeled via the **AWS Pricing Calculator** for **Asia Pacific (Sydney)** at 100% monthly utilization (**0.00 USD** upfront; **1,280.64 USD** 12-month total):

| AWS Service | Configuration Summary | Estimated Monthly Cost |
| :--- | :--- | ---: |
| **Amazon EC2** | 2 × `t3.micro` (Linux, Shared, On-Demand) | 19.27 USD |
| **Elastic Load Balancing** | 1 × Application Load Balancer | 18.98 USD |
| **Amazon RDS for MySQL** | 1 × `db.t3.micro` (Single-AZ, 20 GB `gp2`, On-Demand) | 66.27 USD |
| **Amazon S3** | S3 Standard storage (10 GB/month) | 0.25 USD |
| **Amazon CloudWatch** | Standard Logs (2 GB ingested), 2 metrics | 1.95 USD |
| **Total Monthly Estimate** | **Asia Pacific (Sydney)** | **106.72 USD** |

See [Documentation/E-Commerce-Architecture-Report.pdf](Documentation/E-Commerce-Architecture-Report.pdf) for full architectural details and cost optimization strategies.