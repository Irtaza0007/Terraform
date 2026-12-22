variable "project_name" {
  default = "Project ALPHA Resource"
}



variable "default_tags" {
  type = map(string)
  default = {
    company    = "TechCorp"
    managed_by = "terraform"
  }
}

variable "environment_tags" {
  type = map(string)
  default = {
    environment = "production"
    cost_center = "cc-123"
  }
}


variable "bucket_name" {
  default = "s3 BUCKET for TERRAFORM function"
}



variable "allowed_ports" {
  default = "22, 80, 443"
}


variable "instance_sizes" {
    default = {
    dev = "t2.micro"
    staging = "t2.small"
    production = "t3.medium"
    }
}

variable "environment" {
  default = "production"
}


variable "instance_type" {
  default = "t2.micro"

# validation to ensure that the character length of the instance type is between 2 and 20 characters and that it matches the pattern for valid instance types (e.g., t2.micro, t3.small, etc.)
  validation {
    condition     = length(var.instance_type) >= 2 && length(var.instance_type) <= 20
    error_message = "Instance type must be between 2 and 20 characters."
  }

# validation to ensure that the instance type matches the pattern for valid instance types (e.g., t2.micro, t3.small, etc.)
  validation {
    condition     = can(regex("^t[2-3]\\.[a-z]+$", var.instance_type))
    error_message = "Instance type must match the pattern 't2.micro', 't3.small', etc."
  }

}


variable "backup_name" {
  default = "daily_backup"

  validation {
    condition     = endswith(var.backup_name, "_backup")
    error_message = "Backup name must end with '_backup'."
}
}


variable credential {
  default = "xyz123"
  sensitive = true
}


variable "user_location" {
  default = ["us-east-1", "us-west-2", "us-east-1"]
  description = "The AWS region where the resources will be created."
}

variable "default_location" {
  default = ["us-east-1"]
  description = "The default AWS region where the resources will be created."
}


variable "monthly_cost" {

  default = [-50, 100, 75, 200] 
}