variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile to use"
  type        = string
  default     = "adfs"
}

variable "lambda_function_name" {
  description = "Lambda function name"
  type        = string
}

variable "capacity_provider_name" {
  description = "Lambda capacity provider name"
  type        = string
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

variable "lambda_memory_size" {
  description = "Lambda memory size in MB"
  type        = number
  default     = 4096
}

variable "lambda_runtime" {
  description = "Lambda runtime"
  type        = string
  default     = "python3.14"
}

variable "lambda_handler" {
  description = "Lambda handler"
  type        = string
  default     = "lambda.handler"
}

variable "lambda_publish" {
  description = "Publish Lambda version"
  type        = bool
  default     = true
}

variable "execution_environment_memory_gib_per_vcpu" {
  description = "Execution environment memory per vCPU"
  type        = number
  default     = 4.0
}

variable "per_execution_environment_max_concurrency" {
  description = "Per environment max concurrency"
  type        = number
  default     = 10
}

variable "capacity_provider_scaling_config" {
  description = "Lambda capacity provider scaling configuration"
  type = object({
    scaling_mode = string
  })
  default = {
    scaling_mode = "Auto"
  }
}
