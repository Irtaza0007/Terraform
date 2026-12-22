

data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "static_website" {

  bucket = "${var.bucket_name}-${data.aws_caller_identity.current.account_id}"


}

resource "aws_route53_zone" "site" {
  name = var.domain_name
}

resource "aws_s3_bucket_public_access_block" "block" {
  bucket = aws_s3_bucket.static_website.id

  block_public_acls       = true
  block_public_policy     = false
  ignore_public_acls      = true
  restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "static_website" {
  bucket = aws_s3_bucket.static_website.id

  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_bucket_policy" "public_read" {
  bucket     = aws_s3_bucket.static_website.id
  depends_on = [aws_s3_bucket_public_access_block.block]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicReadWebsiteFiles"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.static_website.arn}/*"
    }]
  })
}



resource "aws_s3_object" "object" {

  # giving path to the file that want to upload in the bucket
  # $path.module mean current directory (day14) & www is our directory to upload
  for_each = fileset("${path.module}/www", "**/*")
  bucket   = aws_s3_bucket.static_website.id
  # we've to iterate from multiple values so each.value
  key    = each.value
  source = "${path.module}/www/${each.value}"
  etag   = filemd5("${path.module}/www/${each.value}")


  content_type = lookup({
    "html" = "text/html",
    "css"  = "text/css",
    "js"   = "application/javascript",
    "json" = "application/json",
    "png"  = "image/png",
    "jpg"  = "image/jpeg",
    "jpeg" = "image/jpeg",
    "gif"  = "image/gif",
    "svg"  = "image/svg+xml",
    "ico"  = "image/x-icon",
    "txt"  = "text/plain"
  }, split(".", each.value)[length(split(".", each.value)) - 1], "application/octet-stream")
}




resource "aws_route53_record" "site_ipv4" {
  zone_id = aws_route53_zone.site.zone_id
  name    = var.domain_name
  type    = "A"

  alias {
    name                   = aws_s3_bucket_website_configuration.static_website.website_domain
    zone_id                = "Z3AQBSTGFYJSTF"
    evaluate_target_health = false
  }
}

