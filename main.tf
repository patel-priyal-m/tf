# ============================================
# Terraform Demo Project - AWS Provider
# ============================================

# Terraform configuration block
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# AWS Provider Configuration
# Uses AWS credentials configured locally (via aws configure or environment variables)
provider "aws" {
  region = var.aws_region
  
  # Default tags applied to all resources
  default_tags {
    tags = {
      Environment = var.environment
      Project     = "TerraformDemo"
      ManagedBy   = "Terraform"
    }
  }
}

# ============================================
# Data Sources (Query existing AWS resources)
# ============================================

# Get information about the default VPC
# data "aws_vpc" "default" {
#   default = true
# }

# Get available availability zones in the region
# data "aws_availability_zones" "available" {
#   state = "available"
# }

# ============================================
# AWS Resources (Commented for demo purposes)
# ============================================

# Example: VPC Resource
# resource "aws_vpc" "main" {
#   cidr_block           = var.vpc_cidr
#   enable_dns_hostnames = true
#   enable_dns_support   = true
#   
#   tags = {
#     Name = "${var.project_name}-vpc"
#   }
# }

# Example: Subnet Resource
# resource "aws_subnet" "public" {
#   vpc_id                  = aws_vpc.main.id
#   cidr_block              = var.subnet_cidr
#   availability_zone       = data.aws_availability_zones.available.names[0]
#   map_public_ip_on_launch = true
#   
#   tags = {
#     Name = "${var.project_name}-public-subnet"
#     Type = "Public"
#   }
# }

# Example: Security Group
# resource "aws_security_group" "web" {
#   name        = "${var.project_name}-web-sg"
#   description = "Security group for web servers"
#   vpc_id      = aws_vpc.main.id
#   
#   # Ingress rules
#   ingress {
#     description = "HTTP from anywhere"
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   
#   ingress {
#     description = "HTTPS from anywhere"
#     from_port   = 443
#     to_port     = 443
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   
#   # Egress rules
#   egress {
#     description = "Allow all outbound traffic"
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   
#   tags = {
#     Name = "${var.project_name}-web-sg"
#   }
# }

# Example: EC2 Instance
# resource "aws_instance" "web" {
#   ami           = var.ec2_ami_id
#   instance_type = var.instance_type
#   subnet_id     = aws_subnet.public.id
#   
#   vpc_security_group_ids = [aws_security_group.web.id]
#   
#   tags = {
#     Name = "${var.project_name}-web-server"
#   }
# }

# Example: S3 Bucket
# resource "aws_s3_bucket" "demo" {
#   bucket = "${var.project_name}-demo-bucket-${random_id.bucket_suffix.hex}"
#   
#   tags = {
#     Name        = "Demo Bucket"
#     Purpose     = "Terraform Demo"
#   }
# }

# Random resource for unique naming
# resource "random_id" "bucket_suffix" {
#   byte_length = 4
# }


