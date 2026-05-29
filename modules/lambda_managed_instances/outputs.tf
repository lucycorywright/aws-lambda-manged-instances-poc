output "lambda_function_name" {
  value = aws_lambda_function.lambda.function_name
}

output "lambda_function_arn" {
  value = aws_lambda_function.lambda.arn
}

output "execution_role_arn" {
  value = aws_iam_role.lambda_execution_role.arn
}

output "operator_role_arn" {
  value = aws_iam_role.capacity_provider_operator_role.arn
}

output "capacity_provider_name" {
  value = aws_lambda_capacity_provider.capacity_provider.name
}

output "capacity_provider_arn" {
  value = aws_lambda_capacity_provider.capacity_provider.arn
}
