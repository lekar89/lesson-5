# --------------------------------------------------
# ECR Repository
# --------------------------------------------------

resource "aws_ecr_repository" "this" {
  name = var.ecr_name

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  image_tag_mutability = "MUTABLE"

  tags = {
    Name        = var.ecr_name
    Environment = "lesson-5"
  }
}


# --------------------------------------------------
# ECR Lifecycle Policy
# --------------------------------------------------
# Автоматичне видалення старих Docker images

resource "aws_ecr_lifecycle_policy" "this" {
  repository = aws_ecr_repository.this.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1

        description = "Keep last 10 images"

        selection = {
          tagStatus   = "any"
          countType   = "imageCountMoreThan"
          countNumber = 10
        }

        action = {
          type = "expire"
        }
      }
    ]
  })
}


# --------------------------------------------------
# ECR Repository Policy
# --------------------------------------------------
# Політика доступу до репозиторію

resource "aws_ecr_repository_policy" "this" {
  repository = aws_ecr_repository.this.name

  policy = jsonencode({
    Version = "2008-10-17"

    Statement = [
      {
        Sid = "AllowPullPush"

        Effect = "Allow"

        Principal = {
          AWS = "*"
        }

        Action = [
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:BatchCheckLayerAvailability",
          "ecr:PutImage",
          "ecr:InitiateLayerUpload",
          "ecr:UploadLayerPart",
          "ecr:CompleteLayerUpload"
        ]
      }
    ]
  })
}