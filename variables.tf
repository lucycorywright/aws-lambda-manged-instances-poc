variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "lambda_function_name" {
  description = "Lambda function name"
  type        = string
  default     = "lambda-managed-instances-poc"
}

variable "capacity_provider_name" {
  description = "Lambda capacity provider name"
  type        = string
  default     = "lambda-managed-instances-poc-capacity-provider"
}

variable "subnet_ids" {
  description = "Subnets for Lambda Managed Instances"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups for Lambda Managed Instances"
  type        = list(string)
}

variable "instance_types" {
  description = "Allowed EC2 instance types"
  type        = list(string)
}

variable "architectures" {
  description = "CPU architectures"
  type        = list(string)
}