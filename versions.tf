terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  # --- TAGS OBRIGATÓRIAS (Aplicadas em tudo) ---
  default_tags {
    tags = {
      Project   = "BootCamp-QuickOrder"
      Owner     = "Grupo 8 Quick Order"  # Tag solicitada
      ManagedBy = "Terraform"
    }
  }
}