variable "trail_name" {
  type = string
}

variable "s3_bucket_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "account_id" {
  type = string
}

variable "enable_log_validation" {
  type    = bool
  default = true
}
