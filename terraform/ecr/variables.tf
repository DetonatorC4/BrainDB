variable "aws-region" {
  description = "AWS region to deploy"
  type        = string
}

variable "backend-repo-name" {
  description = "Name of the backend ECR repository"
  type        = string
}

variable "frontend-repo-name" {
  description = "Name of the frontend ECR repository"
  type        = string
}

variable "runner-iam-role-name" {
  description = "Name of the existing GitLab Runner IAM role to grant ECR access to. Must match `iam-role` in terraform/gitlab-runner's tfvars."
  type        = string
}

variable "max-tagged-image-count" {
  description = "Number of images (any tag status) to retain per repository before the oldest are expired"
  type        = number
}