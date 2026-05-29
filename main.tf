# 1. Compactador Automático: O Terraform vai zipar a pasta 'codigo' para nós
data "archive_file" "codigo_lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/codigo"
  output_path = "${path.module}/funcao_lambda.zip"
}

# 2. Princípio do Menor Privilégio: Criando a "Identidade" (Role) da Função
resource "aws_iam_role" "iam_para_lambda" {
  name = "role_para_lambda_orcamentos"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# 3. O Cérebro: A Função Lambda em si
resource "aws_lambda_function" "processador_orcamentos" {
  filename      = data.archive_file.codigo_lambda_zip.output_path
  function_name = "ProcessadorDeOrcamentos"
  role          = aws_iam_role.iam_para_lambda.arn
  handler       = "app.lambda_handler" # Nome do arquivo (app) + nome da função (lambda_handler)
  
  source_code_hash = data.archive_file.codigo_lambda_zip.output_base64sha256

  runtime = "python3.12" # O motor que vai rodar o seu código

  tags = {
    Environment = "Desenvolvimento"
    Project     = "ServicosServerless"
  }
}