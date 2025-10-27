variable "primary_region" {
  description = "Primary AWS region"
  type        = string
  default     = "us-east-1"
}

variable "replica_region" {
  description = "Replica AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "bucket_name_prefix" {
  description = "Base name for S3 buckets"
  type        = string
  default     = "haroon-multi-region-site-2023-test"
}
