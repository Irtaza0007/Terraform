



# Create S3 bucket
resource "aws_s3_bucket" "first_bucket" {
  bucket = local.bucket_name
  region = var.region
  tags = {
    Name        = local.bucket_name 
    Environment = var.environment
  }
}

resource "aws_instance" "my_instance" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t2.micro"
  tags = {
    Name        = "My EC2 Instance"
    Environment = var.environment
  }
}

# create vpc 

resource "aws_vpc" "sample" {
  cidr_block = "10.0.1.0/24"
  region     = var.region
  tags = {
    Environment = var.environment #local variable
    Name = local.vpc_name
  }
}

