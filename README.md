# Lambda Managed Instances

Terraform project for AWS Lambda/managed instance deployment.

## Files

- `main.tf` - core Terraform resources
- `iam.tf` - IAM roles and policies
- `lambda.tf` - Lambda function setup
- `variables.tf` - Terraform input variables
- `terraform.tfvars` - local values for deployment
- `lambda.py` - Lambda function code

## GitHub repo setup

1. Create a new GitHub repository.
2. Add a remote:
   ```bash
   git remote add origin https://github.com/<username>/<repo>.git
   ```
3. Push:
   ```bash
   git push -u origin master
   ```
