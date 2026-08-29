resource "aws_ecr_repository" "backend" {
  name                 = var.backend-repo-name
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Project   = "braindb"
  }
}

resource "aws_ecr_repository" "frontend" {
  name                 = var.frontend-repo-name
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Project   = "braindb"
  }
}
