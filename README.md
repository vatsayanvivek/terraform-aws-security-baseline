# Terraform AWS Security Baseline

Production-ready Terraform modules for deploying a hardened AWS foundation. Covers VPC networking with flow logs, least-privilege IAM, encryption-by-default S3 buckets, CloudTrail audit logging, GuardDuty threat detection, AWS Config compliance rules, and Security Hub aggregation.

Built from real-world experience securing AWS environments for enterprise clients.

## Architecture

```
┌─────────────────────────────────────────────────────────┐
│                     AWS Account                         │
│                                                         │
│  ┌──────────┐  ┌──────────┐  ┌───────────────────────┐ │
│  │   VPC    │  │CloudTrail│  │    Security Hub        │ │
│  │ Flow Logs│  │ S3 + KMS │  │  ┌───────┐ ┌───────┐  │ │
│  │ 3-AZ    │  │ Log Valid.│  │  │Config │ │Guard  │  │ │
│  │ Public/  │  └──────────┘  │  │ Rules │ │ Duty  │  │ │
│  │ Private  │                │  └───────┘ └───────┘  │ │
│  └──────────┘  ┌──────────┐  └───────────────────────┘ │
│                │   IAM    │                             │
│  ┌──────────┐  │ Boundary │  ┌───────────────────────┐ │
│  │   S3     │  │ Roles    │  │     KMS Keys          │ │
│  │ SSE-KMS  │  └──────────┘  │  CloudTrail / S3 /    │ │
│  │ Versioned│                │  EBS / RDS             │ │
│  └──────────┘                └───────────────────────┘ │
└─────────────────────────────────────────────────────────┘
```

## Directory Structure

```
.
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── terraform.tfvars.example
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── iam/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── cloudtrail/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── guardduty/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── s3-baseline/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── config/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── security-hub/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── policies/
│   └── sentinel/
│       ├── enforce-encryption.sentinel
│       └── restrict-public-access.sentinel
└── .github/
    └── workflows/
        └── terraform-plan.yml
```

## Usage

```hcl
module "security_baseline" {
  source = "./modules/vpc"

  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]
  environment        = "production"
  enable_flow_logs   = true
}

module "cloudtrail" {
  source = "./modules/cloudtrail"

  trail_name         = "org-audit-trail"
  s3_bucket_name     = "my-cloudtrail-logs"
  kms_key_arn        = module.kms.key_arn
  enable_log_validation = true
}

module "guardduty" {
  source = "./modules/guardduty"

  enable_s3_protection  = true
  enable_eks_protection = true
  finding_publishing_frequency = "FIFTEEN_MINUTES"
}
```

## Quick Start

```bash
git clone https://github.com/vatsayanvivek/terraform-aws-security-baseline.git
cd terraform-aws-security-baseline
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values
terraform init
terraform plan
terraform apply
```

## Modules

| Module | Description |
|--------|-------------|
| `vpc` | Multi-AZ VPC with public/private subnets, NAT gateways, flow logs to CloudWatch |
| `iam` | Baseline roles with permission boundaries, password policy, MFA enforcement |
| `cloudtrail` | Organization trail with S3 logging, KMS encryption, log file validation |
| `guardduty` | Threat detection with S3/EKS protection, SNS alerting |
| `s3-baseline` | Encrypted bucket with versioning, lifecycle rules, public access blocks |
| `config` | AWS Config recorder with managed rules for compliance checking |
| `security-hub` | Aggregated security findings from GuardDuty, Config, Inspector |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| aws | >= 5.0 |

## License

MIT
