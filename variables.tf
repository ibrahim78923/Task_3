variable "aws_region" {
  description = "AWS region, e.g. eu-west-1"
  type        = string
}

variable "environment" {
  description = "Environment name used in resource names and tags (dev, staging, prod)"
  type        = string
}

variable "project" {
  description = "Project name used in resource tags"
  type        = string
  default     = "webapp"
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs where ECS tasks run"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "Public subnet IDs where the ALB is deployed"
  type        = list(string)
}

variable "ecr_image_uri" {
  description = "Full ECR image URI including tag or digest"
  type        = string
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN for the HTTPS listener"
  type        = string
}

variable "db_secret_arn" {
  description = "Secrets Manager ARN for DATABASE_URL"
  type        = string
}

variable "desired_count" {
  description = "Desired number of ECS tasks"
  type        = number
  default     = 2
}
