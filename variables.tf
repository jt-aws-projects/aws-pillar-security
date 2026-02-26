variable "aws_region" {
  description = "Primary AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "security"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "security"
}

variable "security_account_id" {
  description = "Security account ID"
  type        = string
  default     = "229789308590"
}

variable "management_account_id" {
  description = "Management account ID"
  type        = string
  default     = "949474132570"
}

variable "alert_email" {
  description = "Email address for security findings and alerts"
  type        = string
}

variable "tags" {
  description = "Default tags applied to all resources"
  type        = map(string)
  default = {
    Project     = "aws-well-architected"
    Pillar      = "security"
    ManagedBy   = "terraform"
    Owner       = "jt-aws-projects"
    Environment = "security"
  }
}
