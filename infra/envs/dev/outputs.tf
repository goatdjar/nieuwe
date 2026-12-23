output "bucket_name" {
  description = "Name of the deployed S3 bucket"
  value       = aws_s3_bucket.app.bucket
}

output "bucket_arn" {
  description = "ARN of the deployed S3 bucket"
  value       = aws_s3_bucket.app.arn
}

output "bucket_region" {
  description = "Region where the bucket lives"
  value       = aws_s3_bucket.app.region
}
