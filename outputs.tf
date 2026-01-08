# ============================================
# Output Values
# ============================================

# Outputs allow you to display values after terraform apply
# and share data between modules

# Simple string outputs from variables
output "project_info" {
  description = "Basic project information"
  value       = "Project: ${var.project_name} | Environment: ${var.environment}"
}

output "aws_region_used" {
  description = "AWS region being used"
  value       = var.aws_region
}

# Number output
output "max_instance_count" {
  description = "Maximum number of instances configured"
  value       = var.max_instances
}

# Boolean output
output "monitoring_enabled" {
  description = "Whether monitoring is enabled"
  value       = var.enable_monitoring
}

# List outputs
output "configured_availability_zones" {
  description = "List of availability zones"
  value       = var.availability_zones
}

output "allowed_security_ports" {
  description = "Allowed ports in security group"
  value       = var.allowed_ports
}

# Map output
output "instance_default_tags" {
  description = "Default tags applied to instances"
  value       = var.instance_tags
}

# Computed/Combined outputs
output "full_resource_name" {
  description = "Example of computed resource name"
  value       = "${var.project_name}-${var.environment}-resource"
}

output "vpc_configuration" {
  description = "VPC configuration summary"
  value = {
    cidr_block  = var.vpc_cidr
    region      = var.aws_region
    environment = var.environment
  }
}

# Sensitive output (won't show in console by default)
output "api_key_configured" {
  description = "Whether API key is set"
  value       = var.api_key != "" ? "Yes" : "No"
  sensitive   = true
}

# Examples of resource outputs (commented since resources are commented)
# output "vpc_id" {
#   description = "ID of the created VPC"
#   value       = aws_vpc.main.id
# }

# output "subnet_id" {
#   description = "ID of the public subnet"
#   value       = aws_subnet.public.id
# }

# output "security_group_id" {
#   description = "ID of the web security group"
#   value       = aws_security_group.web.id
# }

# output "instance_public_ip" {
#   description = "Public IP of the EC2 instance"
#   value       = aws_instance.web.public_ip
# }

# output "s3_bucket_name" {
#   description = "Name of the S3 bucket"
#   value       = aws_s3_bucket.demo.id
# }

# Data source output example (commented)
# output "default_vpc_id" {
#   description = "ID of the default VPC"
#   value       = data.aws_vpc.default.id
# }
