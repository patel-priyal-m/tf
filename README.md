# 🚀 Terraform AWS Demo Project

A comprehensive Terraform demo project showcasing Infrastructure as Code (IaC) concepts with AWS provider. Perfect for learning Terraform basics without creating actual AWS resources.

## 📋 Table of Contents
- [What is Terraform?](#what-is-terraform)
- [Project Structure](#project-structure)
- [Key Concepts](#key-concepts)
- [Getting Started](#getting-started)
- [Common Commands](#common-commands)
- [Troubleshooting](#troubleshooting)

---

## 🤔 What is Terraform?

**Terraform** is an Infrastructure as Code (IaC) tool that lets you define and manage cloud infrastructure using configuration files instead of manual setup.

### Why Use Terraform?
- ✅ **Reproducible**: Create identical infrastructure every time
- ✅ **Version Control**: Track infrastructure changes like code
- ✅ **Automation**: No manual clicking in AWS console
- ✅ **Multi-Cloud**: Works with AWS, Azure, GCP, and more

---

## 📁 Project Structure

```
terraform-demo/
├── main.tf                      # Main configuration (provider, resources)
├── variables.tf                 # Input variable definitions
├── outputs.tf                   # Output value definitions
├── terraform.tfvars.example     # Example values (safe to commit)
├── terraform.tfvars             # Actual values (gitignored)
├── .gitignore                   # Prevents committing secrets
└── README.md                    # This file
```

---

## 🎯 Key Concepts

### 1️⃣ **Provider**
The cloud platform you're working with (AWS, Azure, etc.)

```hcl
provider "aws" {
  region = "us-east-1"
}
```
- Uses AWS credentials from your local configuration (`aws configure`)
- Specifies which AWS region to use

---

### 2️⃣ **Resources**
The infrastructure components you want to create (VPC, EC2, S3, etc.)

```hcl
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  
  tags = {
    Name = "my-vpc"
  }
}
```
- **Resource Type**: `aws_vpc` (what you're creating)
- **Resource Name**: `main` (local reference name)
- **Arguments**: Configuration like `cidr_block`

---

### 3️⃣ **Variables**
Reusable values that make your code flexible

**Two types:**

**A) Variables WITH defaults** (optional to provide)
```hcl
variable "aws_region" {
  type    = string
  default = "us-east-1"
}
```

**B) Variables WITHOUT defaults** (must provide)
```hcl
variable "project_name" {
  type = string
  # No default - user must provide this
}
```

**Variable Types:**
- `string` - Text: `"hello"`
- `number` - Numbers: `42`
- `bool` - True/False: `true`
- `list` - Arrays: `["a", "b", "c"]`
- `map` - Key-value pairs: `{name = "test"}`

---

### 4️⃣ **Outputs**
Values displayed after running Terraform or shared between modules

```hcl
output "vpc_id" {
  value = aws_vpc.main.id
}
```
- Shows important information after deployment
- Can be used by other Terraform modules

---

### 5️⃣ **Data Sources**
Query existing resources (not creating new ones)

```hcl
data "aws_vpc" "default" {
  default = true
}
```
- Retrieves information about existing AWS resources
- Useful when you want to use something that already exists

---

### 6️⃣ **terraform.tfvars**
File where you set actual variable values

```hcl
project_name = "my-demo"
aws_region   = "us-west-2"
```
- ⚠️ **Gitignored** - contains sensitive data
- Use `terraform.tfvars.example` as a template

---

## 🚦 Getting Started

### Prerequisites
1. **Install Terraform**: [Download here](https://www.terraform.io/downloads)
2. **Install AWS CLI**: [Download here](https://aws.amazon.com/cli/)
3. **Configure AWS credentials**: Run `aws configure`

### Setup Steps

**1️⃣ Clone or download this repository**

**2️⃣ Create your variable values file**
```bash
cp terraform.tfvars.example terraform.tfvars
```
Then edit `terraform.tfvars` with your values.

**3️⃣ Initialize Terraform**
```bash
terraform init
```
- Downloads AWS provider plugin
- Sets up backend for state management
- Run this ONCE when starting

**4️⃣ Validate configuration**
```bash
terraform validate
```
- Checks for syntax errors
- Ensures configuration is valid

**5️⃣ Plan infrastructure**
```bash
terraform plan
```
- Shows what Terraform will do
- Preview before making changes
- **No changes are made** (dry run)

**6️⃣ Apply configuration** (commented in this demo)
```bash
terraform apply
```
- Actually creates/updates infrastructure
- Asks for confirmation before proceeding
- ⚠️ **Commented resources won't be created**

**7️⃣ View outputs**
```bash
terraform output
```
- Shows all output values
- Useful for getting resource IDs

**8️⃣ Destroy infrastructure** (when done)
```bash
terraform destroy
```
- Deletes all created resources
- Use carefully in production!

---

## 📝 Common Commands

| Command | Purpose |
|---------|---------|
| `terraform init` | Initialize working directory |
| `terraform validate` | Check configuration syntax |
| `terraform fmt` | Format code properly |
| `terraform plan` | Preview changes |
| `terraform apply` | Create/update resources |
| `terraform destroy` | Delete all resources |
| `terraform output` | Show output values |
| `terraform show` | Inspect current state |

---

## 🔍 Understanding the Files

### **main.tf**
- Contains provider configuration
- Defines resources (VPC, EC2, S3, etc.)
- All resources are commented for demo purposes
- Uncomment to actually create resources

### **variables.tf**
- Declares all input variables
- Specifies types and defaults
- Includes validation rules
- Documents each variable

### **outputs.tf**
- Defines what information to display
- Shows variable values
- Would show resource attributes (if created)

### **terraform.tfvars**
- Sets actual values for variables
- **Gitignored** for security
- Never commit this file!

### **.gitignore**
- Prevents committing sensitive files
- Excludes `.tfstate` files (contain secrets)
- Excludes `terraform.tfvars` (contains credentials)

---

## 🛠️ Troubleshooting

### Error: "No value for required variable"
**Solution**: Add the variable to your `terraform.tfvars` file
```hcl
project_name = "your-value-here"
```

### Error: "Provider registry.terraform.io/hashicorp/aws not installed"
**Solution**: Run `terraform init` to download providers

### Error: "Error loading state: AccessDenied"
**Solution**: Check AWS credentials with `aws configure list`

### Warning: "Values for undeclared variables"
**Solution**: Variable in `.tfvars` but not in `variables.tf` - remove or declare it

---

## 📚 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [HashiCorp Learn](https://learn.hashicorp.com/terraform)

---

## ⚠️ Important Notes

1. **All AWS resources are commented** in this demo to prevent accidental costs
2. **Never commit `terraform.tfvars`** - it contains sensitive data
3. **Always run `terraform plan`** before `terraform apply`
4. **AWS credentials** must be configured locally (`aws configure`)
5. **State files** contain sensitive data - they're gitignored

---

## 🎓 Next Steps

1. Uncomment resources in `main.tf` one at a time
2. Run `terraform plan` to see what will be created
3. Run `terraform apply` to create resources
4. Verify in AWS console
5. Run `terraform destroy` when done to clean up

---

## 📄 License

This is a demo project for learning purposes. Feel free to use and modify as needed.

---

**Happy Learning! 🚀**
