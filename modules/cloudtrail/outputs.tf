output "trail_arn" {
  value = aws_cloudtrail.main.arn
}

output "kms_key_arn" {
  value = aws_kms_key.cloudtrail.arn
}

output "log_group_arn" {
  value = aws_cloudwatch_log_group.cloudtrail.arn
}
