output "vpc_id" {
  description = "ID of the E-Commerce VPC"
  value       = aws_vpc.main.id
}

output "alb_dns_name" {
  description = "Public DNS endpoint of the Application Load Balancer"
  value       = aws_lb.alb.dns_name
}

output "s3_bucket_name" {
  description = "Name of the S3 Product Images Bucket"
  value       = aws_s3_bucket.products.id
}

output "rds_endpoint" {
  description = "Private endpoint of the RDS MySQL database"
  value       = aws_db_instance.mysql.endpoint
}
