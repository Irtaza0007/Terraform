# aws instance resource

resource "aws_instance" "my_instance" {
  count       = var.instance_count
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = var.allowed_vm_types[0] # Use the first allowed VM type from the list
  #region        = tolist(var.allowed_regions)[1] # Use the first allowed region from the list
  region        = var.config.region # Use the region from the config object

  monitoring = var.monitoring_enabled
  associate_public_ip_address = var.associate_public_ip
  
  tags = var.tags
}





resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"

  tags = {
    Name = "allow_tls"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = var.cidr_ipv4[1] # Use the second CIDR block from the list
  from_port         = var.ingress_values[0] # Use the first allowed port from the list
  ip_protocol       = var.ingress_values[1] # Use the first allowed protocol from the list
  to_port           = var.ingress_values[2] # Use the first allowed port from the list
}



resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

