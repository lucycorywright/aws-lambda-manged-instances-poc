# lambda_managed_instances module

Reusable Terraform module for AWS Lambda Managed Instances with a Lambda capacity provider.

## Usage

```hcl
module "lambda_managed_instances" {
  source = "./modules/lambda_managed_instances"

  lambda_function_name                      = var.lambda_function_name
  capacity_provider_name                    = var.capacity_provider_name
  subnet_ids                                = var.subnet_ids
  security_group_ids                         = var.security_group_ids
  instance_types                             = var.instance_types
  architectures                              = var.architectures
  lambda_source_file                         = "${path.root}/lambda.py"

  lambda_memory_size                         = var.lambda_memory_size
  lambda_runtime                             = var.lambda_runtime
  lambda_handler                             = var.lambda_handler
  lambda_publish                             = var.lambda_publish

  execution_environment_memory_gib_per_vcpu  = var.execution_environment_memory_gib_per_vcpu
  per_execution_environment_max_concurrency  = var.per_execution_environment_max_concurrency

  capacity_provider_scaling_config = {
    scaling_mode = "Auto"
  }
}
```

## Extending to scheduled scaling

The module exposes the `capacity_provider_scaling_config` block for the lambda capacity provider.
You can extend the module with scheduled scaling by adding additional resources such as `aws_appautoscaling_scheduled_action` in a child module or the root module.
