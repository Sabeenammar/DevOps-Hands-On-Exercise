variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "fargate-node-app"
}

variable "app_port" {
  description = "Application port"
  type        = number
  default     = 3000
}
