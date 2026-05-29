# Lambda Managed Instances Terraform Module

This repository contains a reusable Terraform module for AWS Lambda Managed Instances.

The module is defined in:

- `modules/lambda_managed_instances`

## Example deployable PoC

This repo also includes a deployable example in the `example/` folder. It contains a standalone root module that uses the reusable module and a sample `lambda.py` function.

## Usage from another GitHub repository

Reference this module directly from GitHub with a subdirectory source path:

```hcl
module "lambda_managed_instances" {
  source = "git::https://github.com/<username>/<repo>.git//modules/lambda_managed_instances"

  lambda_function_name                     = "my-lambda-managed-instance"
  capacity_provider_name                   = "my-capacity-provider"
  subnet_ids                               = ["subnet-xxxxx"]
  security_group_ids                        = ["sg-xxxxx"]
  instance_types                            = ["c6i.2xlarge", "c7i.2xlarge"]
  architectures                             = ["x86_64"]

  lambda_memory_size                        = 4096
  lambda_runtime                            = "python3.14"
  lambda_handler                            = "lambda.handler"
  lambda_publish                            = true

  execution_environment_memory_gib_per_vcpu = 4.0
  per_execution_environment_max_concurrency = 10

  capacity_provider_scaling_config = {
    scaling_mode = "Auto"
  }
}
```

## Scheduled scaling

This module exposes the Lambda capacity provider and its scaling configuration.

To add scheduled scaling, create scheduling resources in the consuming repository and reference:

- `module.lambda_managed_instances.capacity_provider_arn`

## Notes

- The repo contains the reusable Terraform module and an example deployment.
- Use `example/` to deploy a PoC root module.
