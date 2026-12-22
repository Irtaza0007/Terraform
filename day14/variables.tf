
# # Define a variable for the AWS region

# variable "region" {
#   type        = string
#   description = "The AWS region to deploy resources"
#   default     = "ap-south-1"
# }


# # Define a variable for the environment
# variable "environment" {
#   description = "The environment for the resources"
#   type        = string
#   default     = "dev"
# }


# # Define a variable for the instance count
# variable "instance_count" {
#   description = "Number of EC2 instances to create"
#   type        = number
# }

# variable "instance_name" {
#   description = "Name of the EC2 instance"
#   type        = string
#   default     = "My EC2 Instance"
# }


# # Define a variable to enable or disable detailed monitoring for the EC2 instance
# variable "monitoring_enabled" {
#   description = "Enable detailed monitoring for the EC2 instance"
#   type        = bool
#   default     = true
# }

# variable "associate_public_ip" {
#   description = "Whether to associate a public IP address with the EC2 instance"
#   type        = bool
#   default     = true
# }



# variable "cidr_ipv4" {
#   description = "CIDR block for the security group ingress rule"
#   type        = list(string)
#   default     = ["10.0.0.0/8", "192.168.0.0/16", "172.16.0.0/12"]

# }


# variable "allowed_vm_types" {
#   description = "List of allowed VM types"
#   type        = list(string)
#   default     = ["t2.micro", "t2.small", "t2.medium"]
# }


# variable "allowed_regions" {
#   description = "List of allowed AWS regions"
#   type        = set(string)
#   default     = ["us-east-1", "us-west-2", "eu-west-1"]
# }


variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Name        = "My first instance"
    created_by  = "Terraform"
  }
}

# variable "ingress_values" {
#   type    = tuple([number, string, number])
#   default = [443, "tcp", 443]
# }



# variable "config" {

#   type = object({

#     region             = string
#     monitoring_enabled = bool
#     instance_count     = number
#   })

#   default = {
#     region             = "us-east-1"
#     monitoring_enabled = true
#     instance_count     = 1
#   }
# }

# variable "bucket_name" {
#   description = "Set of the S3 bucket"
#   type        = list(string)
#   default     = ["my-unique-bucket-name-123", "my-unique-bucket-name-456"]
# }

# variable "bucket_name_set" {
#   description = "Set of the S3 bucket"
#   type        = set(string)
#   default     = ["my-unique-bucket-name-123456990", "my-unique-bucket-name-796096"]
# }




# variable "ingress_rules" {
#   description = "List of ingress rules for security group"
#   type = list(object({
#     from_port   = number
#     to_port     = number
#     protocol    = string
#     cidr_blocks = list(string)
#     description = string
#   }))
#   default = [
#     {
#       from_port   = 80
#       to_port     = 80
#       protocol    = "tcp"
#       cidr_blocks = ["0.0.0.0/0"]
#       description = "HTTP"
#     },
#     {
#       from_port   = 443
#       to_port     = 443
#       protocol    = "tcp"
#       cidr_blocks = ["0.0.0.0/0"]
#       description = "HTTPS"
#     }
#   ]
# }


variable "bucket_name" {
  description = "Lowercase S3 bucket name prefix; the AWS account ID is appended for uniqueness"
  type        = string
  default     = "convex-ecommerce-store"
}

variable "domain_name" {
  description = "Custom domain name for the S3 static website"
  type        = string
  default     = "convex-ecommerce.store"
}


