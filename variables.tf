variable "aws_region" {
  description = "Região AWS"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome do projeto"
  default     = "quick-order-sa"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "db_user" {
  default = "admin"
}