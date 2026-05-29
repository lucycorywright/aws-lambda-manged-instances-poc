# Example Deployable PoC

This example shows how to deploy the reusable Lambda Managed Instances module from this repository.

## Usage

1. Update `terraform.tfvars` with your own `subnet_ids` and `security_group_ids`.
2. Run:
   ```bash
   cd example
   terraform init
   terraform plan -var-file=terraform.tfvars
   terraform apply -var-file=terraform.tfvars
   ```

## What it includes

- `main.tf` - root Terraform configuration calling the reusable module.
- `variables.tf` - input variables for the example.
- `outputs.tf` - module output values.
- `terraform.tfvars` - sample deployment values.
- `lambda.py` - Lambda function code referenced by the module.

## Notes

- The module source is referenced relative to the example folder:
  `../modules/lambda_managed_instances`
- This example is deployable and isolates PoC configuration from the reusable module.
