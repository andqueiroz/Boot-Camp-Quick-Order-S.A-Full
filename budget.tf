resource "aws_budgets_budget" "cost_alert" {
  name              = "alerta-de-custos-mensal"
  budget_type       = "COST"
  limit_amount      = "10"
  limit_unit        = "USD"
  time_unit         = "MONTHLY"
  time_period_start = "2024-01-01_00:00"

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    
    # --- CORREÇÃO AQUI ---
    subscriber_email_addresses = [
      "andre.qnascimento@aluno.impacta.edu.br", 
      "and.queiroz@hotmail.com", 
      "and.sp.queiroz@gmail.com"
    ]
  }
}