variable "environment" {
  type = string
}

variable "project_name" {
  type    = string
  default = "security-baseline"
}

variable "account_id" {
  description = "AWS account ID"
  type        = string
}
