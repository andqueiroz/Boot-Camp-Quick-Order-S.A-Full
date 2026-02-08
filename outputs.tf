output "landing_page_url" {
  description = "Acesse o Portal do Grupo 8"
  value       = "http://${aws_lb.main.dns_name}"
}