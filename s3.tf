resource "aws_s3_bucket" "tf_s3_bucket" {
  bucket = "nodejs-bkt2001"  # must be globally unique
  tags = {
    Name        = "NodeJs Static Files"
    Environment = "Dev"
  }
}

# Upload all files from local folder to S3
resource "aws_s3_object" "images" {
  for_each = fileset("C:/Users/uppal/OneDrive/Desktop/copilot/images", "**")

  bucket = aws_s3_bucket.tf_s3_bucket.bucket
  key    = "images/${each.value}"  # key inside S3
  source = "C:/Users/uppal/OneDrive/Desktop/copilot/images/${each.value}"  # local path
  etag   = filemd5("C:/Users/uppal/OneDrive/Desktop/copilot/images/${each.value}")
}

output "s3_bucket_id" {
  value = aws_s3_bucket.tf_s3_bucket.id
}
