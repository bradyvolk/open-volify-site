variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, production)"
  type        = string
  default     = "production"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "open-volify-site"
}

variable "domain_name" {
  description = "Custom domain name for CloudFront. Leave empty until the ACM cert is ready and DNS cutover is planned (see Task 8 of the site-repo-split plan)."
  type        = string
  default     = ""
}

variable "acm_certificate_arn" {
  description = "ARN of ACM certificate for the custom domain (must be issued in us-east-1)"
  type        = string
  default     = ""
}
