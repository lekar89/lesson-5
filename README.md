# Lesson 5 — Terraform AWS Infrastructure

## 📌 Опис проєкту

Цей проєкт створює базову AWS інфраструктуру за допомогою Terraform, яка включає:

- S3 bucket для зберігання Terraform state
- DynamoDB для блокування state (state locking)
- VPC з публічними та приватними підмережами
- ECR репозиторій для Docker images

Проєкт побудований з використанням модульного підходу для зручності масштабування та повторного використання.

---

## 📁 Структура проєкту


lesson-5/
│
├── main.tf # Підключення всіх модулів
├── backend.tf # Конфігурація Terraform backend (S3 + DynamoDB)
├── outputs.tf # Загальні outputs
├── README.md # Документація
│
└── modules/
│
├── s3-backend/ # S3 + DynamoDB для state management
│ ├── s3.tf
│ ├── dynamodb.tf
│ ├── variables.tf
│ └── outputs.tf
│
├── vpc/ # Мережева інфраструктура AWS
│ ├── vpc.tf
│ ├── routes.tf
│ ├── variables.tf
│ └── outputs.tf
│
└── ecr/ # Docker registry (ECR)
├── ecr.tf
├── variables.tf
└── outputs.tf