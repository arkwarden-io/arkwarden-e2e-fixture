output "bucket_id" {
  description = "ID of the logs bucket."
  value       = aws_s3_bucket.logs.id
}
