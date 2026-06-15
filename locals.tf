locals {
  name_prefix = "${var.environment}-${var.project}"

  common_tags = {
    Environment = var.environment
    ManagedBy   = "terraform"
    Project     = var.project
  }

  # Extract repository name from image URI for least-privilege ECR IAM policy.
  ecr_image_path      = element(split("/", var.ecr_image_uri), length(split("/", var.ecr_image_uri)) - 1)
  ecr_repository_name = split(":", local.ecr_image_path)[0]
}
