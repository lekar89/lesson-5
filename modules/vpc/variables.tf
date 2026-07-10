variable "vpc_name" {
  description = "Назва VPC"
  type        = string
}


variable "vpc_cidr_block" {
  description = "CIDR блок для VPC"
  type        = string
}


variable "public_subnets" {
  description = "Список CIDR блоків для public subnet"
  type        = list(string)
}


variable "private_subnets" {
  description = "Список CIDR блоків для private subnet"
  type        = list(string)
}


variable "availability_zones" {
  description = "Список Availability Zones для підмереж"
  type        = list(string)
}