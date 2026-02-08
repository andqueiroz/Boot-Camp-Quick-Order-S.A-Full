resource "aws_db_subnet_group" "main" {
  name       = "${var.project_name}-db-group"
  subnet_ids = aws_subnet.private_db[*].id
  tags       = { Name = "${var.project_name}-db-group" }
}

# --- CORREÇÃO DO ERRO DE SENHA ---
resource "random_password" "db_password" {
  length           = 16
  special          = false  # <--- Isso corrige o erro do RDS
  upper            = true
  lower            = true
  numeric          = true
}

resource "aws_secretsmanager_secret" "db_creds" {
  name                    = "${var.project_name}-db-credentials-fixed"
  recovery_window_in_days = 0 
  tags                    = { Name = "${var.project_name}-db-secret" }
}

resource "aws_secretsmanager_secret_version" "db_creds_val" {
  secret_id     = aws_secretsmanager_secret.db_creds.id
  secret_string = jsonencode({
    username = var.db_user
    password = random_password.db_password.result
  })
}

resource "aws_db_instance" "default" {
  allocated_storage      = 20
  db_name                = "quickorderdb"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = var.db_user
  password               = random_password.db_password.result
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.db.id]
  multi_az               = true
  skip_final_snapshot    = true
  tags                   = { Name = "${var.project_name}-rds" }
}