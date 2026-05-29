output "nome_da_funcao" {
  description = "O nome oficial da funcao Lambda provisionada"
  value       = aws_lambda_function.processador_orcamentos.function_name
}