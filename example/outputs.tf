output "lambda_function_name" {
  value = module.lambda_managed_instances.lambda_function_name
}

output "lambda_function_arn" {
  value = module.lambda_managed_instances.lambda_function_arn
}

output "capacity_provider_arn" {
  value = module.lambda_managed_instances.capacity_provider_arn
}
