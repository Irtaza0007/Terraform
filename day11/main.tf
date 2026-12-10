# # resource "aws_instance" "example" {
# #   ami           = "ami-0ff8a91507f77f867"
# #   #instance_type = "t3.micro"
# #   count         = var.instance_count
# #   instance_type = var.environment == "dev" ? "t2.micro" : "t3.micro"
# #   tags = var.tags

# # }



# resource "aws_security_group" "example" {
#   name   = "sg"
 

#   dynamic "ingress" {
#     for_each = var.ingress_rules
#     content {
#       from_port = ingress.value.from_port
#       to_port   =  ingress.value.to_port
#       protocol = ingress.value.protocol
#       cidr_blocks = ingress.value.cidr_blocks
#       description = "Allow HTTP traffic"
#                      }
#   }
#   egress  = []
# }



resource "aws_instance" "splat_example" {
  count = var.instance_count
  
  ami           = "ami-0ff8a91507f77f867"
  instance_type = "t2.micro"
  
  tags = {
    Name = "instance-${count.index + 1}"
  }
}

# Use splat expressions to extract values from all instances
locals {
  # Get all instance IDs in one line using [*]
  all_instance_ids = aws_instance.splat_example[*].id
  # Get all private IPs using [*]
  all_private_ips = aws_instance.splat_example[*].private_ip
}