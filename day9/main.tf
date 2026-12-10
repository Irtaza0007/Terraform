# # # resource "aws_instance" "example" {
# # #    ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
# # #   instance_type = var.allowed_vm_types[0]
# # #   region        = tolist(var.allowed_regions)[0]

# # #   tags = var.tags

# # #   lifecycle {
   
# # #     prevent_destroy       = false
# # #   }
# # # }


# # resource "aws_security_group" "app_sg" {
# #   name = "app-security-group"
# #   # ... security rules ...
# # }

# # resource "aws_instance" "app_with_sg" {
# #   ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
# #   instance_type = var.allowed_vm_types[0]
# #   vpc_security_group_ids = [aws_security_group.app_sg.id]


# #   lifecycle {
# #     replace_triggered_by = [
# #       aws_security_group.app_sg.id  # Replace instance when SG changes
# #     ]
# #   }
# # }








# # ==============================
# # Example 4: precondition
# # Use Case: Ensure we're deploying in an allowed region
# # ==============================

# resource "aws_s3_bucket" "regional_validation" {
#   bucket = "validated-corvit-region-bucket-${var.environment}-${var.region}"

#   tags = var.tags

#   # Lifecycle Rule: Validate region before creating resource
#   # This prevents resource creation in unauthorized regions
#   lifecycle {
#     precondition {
#       condition     = contains(var.allowed_regions, var.region)
#       error_message = "ERROR: This resource can only be created in allowed regions: ${join(", ", var.allowed_regions)}. Current region: ${var.region}"
#     }
#   }
# }



resource "aws_s3_bucket" "compliance_bucket" {
  bucket = "compliance-corvit-bucket-${var.environment}-${var.region}"

  tags = var.tags
  

  # Lifecycle Rule: Validate bucket has required tags after creation
  # This ensures compliance with organizational tagging policies
  lifecycle {
    postcondition {
      condition     = contains(keys(self.tags), "Compliance")
      error_message = "ERROR: Bucket must have a 'Compliance' tag for audit purposes!"
    }

    postcondition {
      condition     = contains(keys(self.tags), "Environment")
      error_message = "ERROR: Bucket must have an 'Environment' tag!"
    }
  }
}