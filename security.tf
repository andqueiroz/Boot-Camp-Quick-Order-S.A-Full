# --- Security Group do Load Balancer (Público) ---
resource "aws_security_group" "alb" {
  name        = "${var.project_name}-alb-sg"
  description = "Permite acesso Web (HTTP/HTTPS)"
  vpc_id      = aws_vpc.main.id

  # Regra 1: HTTP (Porta 80)
  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Regra 2: HTTPS (Porta 443)
  ingress {
    description = "Allow HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  tags = { Name = "${var.project_name}-alb-sg" }
}

# --- Security Group das EC2 (Privado) ---
resource "aws_security_group" "ec2" {
  name        = "${var.project_name}-ec2-sg"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id] # Só aceita do ALB
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { Name = "${var.project_name}-ec2-sg" }
}

# --- Security Group do Banco de Dados ---
resource "aws_security_group" "db" {
  name        = "${var.project_name}-db-sg"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    cidr_blocks     = [var.vpc_cidr]
  }
  tags = { Name = "${var.project_name}-db-sg" }
}

# --- WAF (Web Application Firewall) ---
resource "aws_wafv2_web_acl" "main" {
  name        = "${var.project_name}-waf"
  description = "WAF para proteger o ALB"
  scope       = "REGIONAL"

  # --- CORREÇÃO DO ERRO DE SINTAXE ---
  # O bloco default_action precisa estar expandido assim:
  default_action {
    allow {}
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "MainWAF"
    sampled_requests_enabled   = true
  }
  
  tags = { Name = "${var.project_name}-waf" }
}