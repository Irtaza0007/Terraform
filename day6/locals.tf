# Define a local variable for the bucket and VPC name
locals {
  bucket_name = "${var.channel_name}-bucket-corvit-${var.environment}"
  vpc_name    = "${var.environment}-vpc"
}
