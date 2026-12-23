variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Project name used for resource naming"
  type        = string
  default     = "nieuwe"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}
