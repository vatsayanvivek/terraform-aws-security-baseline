data "aws_caller_identity" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id
  name_prefix = "${var.project_name}-${var.environment}"
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  environment        = var.environment
  project_name       = var.project_name
  enable_flow_logs   = true
}

module "iam" {
  source = "./modules/iam"

  environment  = var.environment
  project_name = var.project_name
  account_id   = local.account_id
}

module "cloudtrail" {
  source = "./modules/cloudtrail"

  trail_name              = "${local.name_prefix}-trail"
  s3_bucket_name          = var.cloudtrail_bucket_name
  environment             = var.environment
  account_id              = local.account_id
  enable_log_validation   = true
}

module "s3_baseline" {
  source = "./modules/s3-baseline"

  bucket_name  = var.cloudtrail_bucket_name
  environment  = var.environment
  account_id   = local.account_id
}

module "config_baseline" {
  source = "./modules/s3-baseline"

  bucket_name  = var.config_bucket_name
  environment  = var.environment
  account_id   = local.account_id
}

module "guardduty" {
  count  = var.enable_guardduty ? 1 : 0
  source = "./modules/guardduty"

  environment                  = var.environment
  enable_s3_protection         = true
  enable_eks_protection        = true
  finding_publishing_frequency = "FIFTEEN_MINUTES"
}

module "config" {
  source = "./modules/config"

  s3_bucket_name = var.config_bucket_name
  environment    = var.environment

  depends_on = [module.config_baseline]
}

module "security_hub" {
  count  = var.enable_security_hub ? 1 : 0
  source = "./modules/security-hub"

  environment = var.environment

  depends_on = [module.guardduty, module.config]
}
