output "primary_bucket_name" {
  value = aws_s3_bucket.primary.bucket
}

output "replica_bucket_name" {
  value = aws_s3_bucket.replica.bucket
}

output "cloudfront_domain" {
  value = aws_cloudfront_distribution.cdn.domain_name
}
