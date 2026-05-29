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

variable "lambda_source_file" {
  description = "Path to Lambda source file to archive"
  type        = string
  default     = ""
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
  description = "Whether to publish the Lambda function"
  type        = bool
  default     = true
}

variable "execution_environment_memory_gib_per_vcpu" {
  description = "Lambda managed instance memory per vCPU"
  type        = number
  default     = 4.0
}

variable "per_execution_environment_max_concurrency" {
  description = "Lambda managed instance max concurrency"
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

variable "lambda_execution_role_name" {
  description = "IAM role name for Lambda execution"
  type        = string
  default     = "lambda_execution_role_poc"
}

variable "capacity_provider_operator_role_name" {
  description = "IAM role name for capacity provider operator"
  type        = string
  default     = "lambda_capacity_provider_operator_role_poc"
}
