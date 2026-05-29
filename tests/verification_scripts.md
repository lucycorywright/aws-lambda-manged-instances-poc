## Execution Role Evidence

> aws iam get-role --role-name lambda_execution_role_poc

## Operator Role Evidence

> aws iam get-role --role-name lambda_capacity_provider_operator_role_poc

## Operator Policy Attachment Evidence

> aws iam list-attached-role-policies --role-name lambda_capacity_provider_operator_role_poc

## Capacity Provider Evidence

List the lambda capacity providers:

> aws lambda list-capacity-providers

## Lambda Execution Evidence

To invoke the lambda and store the repsonse in a file response.json:

> aws lambda invoke --function-name lambda-managed-instances-poc response.json