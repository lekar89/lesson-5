variable "ecr_name" {
  description = "Назва ECR репозиторію"
  type        = string
}


variable "scan_on_push" {
  description = "Увімкнути автоматичне сканування Docker images після push"
  type        = bool
  default     = true
}