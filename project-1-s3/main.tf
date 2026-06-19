provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "my_web" {
  bucket = "my-unique-terraform-bucket-for-terrafoam-tutorial"
}

resource "aws_s3_bucket_website_configuration" "website_config" {
  bucket = aws_s3_bucket.my_web.id

  index_document {
    suffix  = "index.html"
  }
}

# This resource is required to make the bucket publicly accessible
resource "aws_s3_bucket_public_access_block" "public_access" {
    bucket = aws_s3_bucket.my_web.id
    block_public_acls       = false
    block_public_policy     = false
    ignore_public_acls      = false
    restrict_public_buckets = false
}
