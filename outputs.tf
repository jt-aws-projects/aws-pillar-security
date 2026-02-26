output "cloudtrail_bucket_name" {
  description = "S3 bucket storing CloudTrail logs"
  value       = aws_s3_bucket.cloudtrail.bucket
}

output "cloudtrail_kms_key_arn" {
  description = "KMS key ARN used to encrypt CloudTrail logs"
  value       = aws_kms_key.cloudtrail.arn
}

output "guardduty_detector_id" {
  description = "GuardDuty detector ID"
  value       = aws_guardduty_detector.main.id
}

output "security_hub_id" {
  description = "Security Hub account ID"
  value       = aws_securityhub_account.main.id
}

output "macie_account_id" {
  description = "Macie account ID"
  value       = aws_macie2_account.main.id
}

output "config_bucket_name" {
  description = "S3 bucket storing AWS Config logs"
  value       = aws_s3_bucket.config.bucket
}

output "sns_topic_arn" {
  description = "SNS topic ARN for security alerts"
  value       = aws_sns_topic.security_alerts.arn
}
