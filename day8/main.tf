
resource "aws_s3_bucket" "my_bucket_1" {
  count = 2
  bucket = var.bucket_name[count.index]
  tags = var.tags
}



resource "aws_s3_bucket" "my_bucket_2" {
    for_each = var.bucket_name_set
    bucket = each.value
  tags = var.tags

depends_on = [aws_s3_bucket.my_bucket_1]

}