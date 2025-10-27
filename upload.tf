resource "aws_s3_object" "index_file" {
  bucket       = aws_s3_bucket.primary.id
  key          = "index.html"
  source       = "${path.module}/index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "error_file" {
  bucket       = aws_s3_bucket.primary.id
  key          = "error.html"
  source       = "${path.module}/error.html"
  content_type = "text/html"
}
