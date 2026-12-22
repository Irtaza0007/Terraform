# output "aws_instance_id" {
#   value       = aws_instance.splat_example[*].id
#   description = "The ID of the created EC2 instance"
# } 

output "route53_nameservers" {
  value       = aws_route53_zone.site.name_servers
  description = "Set these nameservers at your domain registrar"
}

output "custom_domain_url" {
  value       = "http://${var.domain_name}"
  description = "URL of the static website"
}

output "s3_website_endpoint" {
  value       = aws_s3_bucket_website_configuration.static_website.website_endpoint
  description = "S3 website endpoint (HTTP only)"
}