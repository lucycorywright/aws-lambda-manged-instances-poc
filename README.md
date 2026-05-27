# Lambda Managed Instances

Terraform project for AWS Lambda/managed instance deployment (proof of concept).

## Files

- `main.tf` - core Terraform resources
- `iam.tf` - IAM roles and policies
- `lambda.tf` - Lambda function setup
- `variables.tf` - Terraform input variables
- `terraform.tfvars` - local values for deployment
- `lambda.py` - Lambda function code

## Usage

Define the following variables in terraform.tfvars: 
- aws_region 
- lambda_function_name 
- capacity_provider_name 
- instance_types
- architectures
- subnet_ids
- security_group_ids

Run terraform init, plan, and apply as usual.
