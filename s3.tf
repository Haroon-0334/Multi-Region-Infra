# Primary S3 Bucket
resource "aws_s3_bucket" "primary" {
  bucket = "${var.bucket_name_prefix}-primary"
  force_destroy = true
  tags = {
    Name = "PrimaryBucket"
  }
}

# Enable versioning on primary
resource "aws_s3_bucket_versioning" "primary_versioning" {
  bucket = aws_s3_bucket.primary.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Block all public access (secure)
resource "aws_s3_bucket_public_access_block" "primary_public_access" {
  bucket = aws_s3_bucket.primary.id
  

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Replica S3 Bucket (for future replication)
resource "aws_s3_bucket" "replica" {
  provider = aws.replica
  bucket   = "${var.bucket_name_prefix}-replica"
  force_destroy = true
  tags = {
    Name = "ReplicaBucket"
  }
}

# Enable versioning on replica
resource "aws_s3_bucket_versioning" "replica_versioning" {
  provider = aws.replica
  bucket   = aws_s3_bucket.replica.id
  versioning_configuration {
    status = "Enabled"
  }
}
