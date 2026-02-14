output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "cloudtrail_arn" {
  description = "ARN of the CloudTrail trail"
  value       = module.cloudtrail.trail_arn
}

output "guardduty_detector_id" {
  description = "GuardDuty detector ID"
  value       = var.enable_guardduty ? module.guardduty[0].detector_id : null
}

output "config_recorder_id" {
  description = "AWS Config recorder ID"
  value       = module.config.recorder_id
}

output "kms_key_arn" {
  description = "KMS key ARN used for encryption"
  value       = module.cloudtrail.kms_key_arn
}
