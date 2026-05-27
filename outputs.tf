output "lambda_name" {
  value = aws_lambda_function.poc_lambda.function_name
}

output "execution_role" {
  value = aws_iam_role.lambda_execution_role.arn
}

output "operator_role" {
  value = aws_iam_role.capacity_provider_operator_role.arn
}

output "capacity_provider_name" {
  value = aws_lambda_capacity_provider.poc_lambda_capacity_provider.name
}

output "capacity_provider_arn" {
  value = aws_lambda_capacity_provider.poc_lambda_capacity_provider.arn
}