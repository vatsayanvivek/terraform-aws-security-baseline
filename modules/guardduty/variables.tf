variable "environment" {
  type = string
}

variable "enable_s3_protection" {
  type    = bool
  default = true
}

variable "enable_eks_protection" {
  type    = bool
  default = true
}

variable "finding_publishing_frequency" {
  type    = string
  default = "FIFTEEN_MINUTES"
}
