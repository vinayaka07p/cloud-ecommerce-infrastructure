# 1. ALB Security Group (Public HTTP Entry)
resource "aws_security_group" "alb_sg" {
  name        = "ecommerce-alb-sg-tf"
  description = "Allow public HTTP traffic to Application Load Balancer"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTP from Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ecommerce-alb-sg"
  }
}

# 2. Web Tier Security Group (Only accepts HTTP from ALB)
resource "aws_security_group" "web_sg" {
  name        = "ecommerce-web-sg-tf"
  description = "Allow HTTP strictly from ALB Security Group"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "HTTP from ALB only"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ecommerce-web-sg"
  }
}

# 3. Database Tier Security Group (Only accepts MySQL 3306 from Web Servers)
resource "aws_security_group" "rds_sg" {
  name        = "ecommerce-rds-sg-tf"
  description = "Allow MySQL traffic strictly from Web Tier Security Group"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "MySQL from Web Servers only"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ecommerce-rds-sg"
  }
}
