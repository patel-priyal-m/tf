# ============================================
# Input Variables
# ============================================

# Variables WITHOUT default values (must be provided)
# ---------------------------------------------

variable "project_name" {
  description = "Name of the project, used for resource naming"
  type        = string
  # This variable must be provided via terraform.tfvars or CLI
}

variable "owner_email" {
  description = "Email address of the project owner"
  type        = string
  # Required input - will prompt if not provided
}

# Variables WITH default values
# ---------------------------------------------

variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

# Number variable
variable "max_instances" {
  description = "Maximum number of EC2 instances"
  type        = number
  default     = 3
}

# Boolean variable
variable "enable_monitoring" {
  description = "Enable detailed CloudWatch monitoring"
  type        = bool
  default     = true
}

# List variable
variable "availability_zones" {
  description = "List of availability zones to use"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "allowed_ports" {
  description = "List of allowed ports for security group"
  type        = list(number)
  default     = [80, 443, 22]
}

# Map variable
variable "instance_tags" {
  description = "Additional tags for EC2 instances"
  type        = map(string)
  default = {
    Backup     = "daily"
    Monitoring = "enabled"
  }
}

# Network CIDR blocks
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

# EC2 Configuration
variable "ec2_ami_id" {
  description = "AMI ID for EC2 instance (Amazon Linux 2023)"
  type        = string
  default     = "ami-0c55b159cbfafe1f0" # Example AMI ID
}

# Variable with validation
variable "instance_type_validated" {
  description = "EC2 instance type with validation"
  type        = string
  default     = "t2.micro"
  
  validation {
    condition     = contains(["t2.micro", "t2.small", "t3.micro"], var.instance_type_validated)
    error_message = "Instance type must be t2.micro, t2.small, or t3.micro"
  }
}

# Sensitive variable (won't show in logs)
variable "api_key" {
  description = "API key for external service"
  type        = string
  default     = "dummy-key-for-demo"
  sensitive   = true
}
