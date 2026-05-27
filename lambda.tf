resource "aws_lambda_capacity_provider" "poc_lambda_capacity_provider" {
  name = "lambda-managed-instances-poc-capacity-provider"
  
  vpc_config {
    subnet_ids = var.subnet_ids
    security_group_ids = var.security_group_ids
  }

  permissions_config {
    capacity_provider_operator_role_arn = aws_iam_role.capacity_provider_operator_role.arn
  }

  instance_requirements {
    architectures =  var.architectures
    allowed_instance_types = var.instance_types
  }

  capacity_provider_scaling_config {
    scaling_mode = "Auto"
    # This is what we can extend to enable Scheduled Scaling
  }
}

data "archive_file" "poc_lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda.py"
  output_path = "${path.module}/lambda.zip"
}

resource "aws_lambda_function" "poc_lambda" {
  function_name = var.lambda_function_name
  role          = aws_iam_role.lambda_execution_role.arn
  handler       = "lambda.handler"
  runtime       = "python3.14"

  memory_size = 4096
  publish = true

  filename         = data.archive_file.poc_lambda_zip.output_path
  source_code_hash = data.archive_file.poc_lambda_zip.output_base64sha256

  capacity_provider_config {
    lambda_managed_instances_capacity_provider_config {
      capacity_provider_arn = aws_lambda_capacity_provider.poc_lambda_capacity_provider.arn
      execution_environment_memory_gib_per_vcpu = 4.0
      per_execution_environment_max_concurrency = 10
    }
  }
}