# Disaster Recovery (DR) Plan – CloudCart E-Commerce Infrastructure

## 1. Backup Frequency & Data Protection Strategy
- **Compute Layer (EC2 & Custom AMI):** Automated daily EBS volume snapshots via Amazon Data Lifecycle Manager (every 24 hours, 7-day retention) combined with the pre-baked golden image (`ecommerce-web-ami`) and Auto Scaling Launch Template (`ecommerce-web-lt`).
- **Database Layer (Amazon RDS MySQL):** Automated daily backups (1-day Free Tier retention window; expandable to 7–35 days in production) with point-in-time recovery (PITR) transaction logs and manual DB snapshots prior to schema changes.
- **Object Storage Layer (Amazon S3):** S3 Bucket Versioning enabled on `vinayaka-ecommerce-products-2026` to protect against accidental deletion or overwriting, paired with SSE-S3 encryption at rest.

## 2. Recovery Process (Step-by-Step)
1. **Web/Application Tier Failure:** If an EC2 instance fails health checks, the Application Load Balancer (`ecommerce-alb`) immediately stops routing traffic to it, and the Auto Scaling Group (`ecommerce-asg`) automatically provisions a replacement instance from `ecommerce-web-ami` across healthy Availability Zones (`ap-southeast-2a` / `ap-southeast-2c`).
2. **Database Corruption or Loss:** In the Amazon RDS Console, select the latest automated backup or DB snapshot (`ecommerce-mysql-db`), execute **Restore to point in time** (or **Restore snapshot**) into `ecommerce-db-subnet-group` with `ecommerce-rds-sg`, and update the application database endpoint.
3. **Product Asset Accidental Deletion:** Open `vinayaka-ecommerce-products-2026` in Amazon S3, enable **Show versions**, select the delete marker or previous object version, and restore the prior clean object version.

## 3. Recovery Objectives & Estimated Recovery Time
- **Recovery Point Objective (RPO):** Near-zero (0 minutes) for stateless web nodes (AMI/Launch Template) and S3 versioned objects; up to 5 minutes for RDS transaction logs (or 24 hours for daily EBS snapshots).
- **Recovery Time Objective (RTO) / Estimated Recovery Time:**
  - **Single EC2 Instance Outage:** ~2–3 minutes (fully automated via ALB health check + Auto Scaling Group).
  - **Full Multi-Tier Environment / Database Restore:** ~15–20 minutes (restoring RDS snapshot + updating connection endpoint).