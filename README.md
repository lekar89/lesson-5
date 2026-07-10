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


---

# ⚙️ Вимоги

Перед початком роботи необхідно встановити:

- Terraform >= 1.5.0
- AWS CLI
- Налаштований AWS Account
- AWS credentials


Перевірка Terraform:

```bash
terraform version

Перевірка AWS:

aws sts get-caller-identity

Робота з Terraform
1. Ініціалізація Terraform

Звичайна ініціалізація:

terraform init

Якщо backend S3 ще не створений:

terraform init -backend=false
2. Створення S3 backend та DynamoDB

Спочатку створюємо ресурси для Terraform state:

terraform apply -target=module.s3_backend

Після створення S3 bucket і DynamoDB виконуємо міграцію state:

terraform init -migrate-state
3. Перевірка конфігурації

Форматування Terraform файлів:

terraform fmt -recursive

Перевірка конфігурації:

terraform validate
4. Перегляд плану змін

Перед застосуванням інфраструктури:

terraform plan
5. Розгортання інфраструктури

Створення AWS ресурсів:

terraform apply

Для підтвердження:

yes
6. Перегляд створених ресурсів

Отримати Terraform outputs:

terraform output
7. Видалення інфраструктури

Для повного видалення ресурсів AWS:

terraform destroy

Підтвердити:

yes

Опис Terraform модулів
s3-backend

Модуль відповідає за безпечне зберігання Terraform state.

Створює:

S3 bucket
Versioning
Encryption AES256
Public Access Block
Ownership Controls
DynamoDB table для блокування state
vpc

Модуль створює мережеву інфраструктуру AWS.

Створює:

VPC 10.0.0.0/16
3 public subnet
3 private subnet
Internet Gateway
NAT Gateway
Public Route Table
Private Route Table

Архітектура:

Internet
   |
Internet Gateway
   |
Public Subnets
   |
NAT Gateway
   |
Private Subnets
ecr

Модуль створює Docker registry.

Створює:

ECR repository
Image scanning on push
Repository Policy
Lifecycle Policy

Lifecycle Policy зберігає останні 10 Docker images.

Terraform Backend

Terraform state зберігається у:

S3:
terraform-state-bucket-vl-01

DynamoDB:
terraform-locks

Backend забезпечує:

централізоване зберігання state
блокування одночасних змін
шифрування state