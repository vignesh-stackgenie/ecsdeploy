variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
}

variable "project_name" {
  description = "Project name for tagging and resource naming"
  type        = string
}

variable "environment" {
  description = "Deployment environment (e.g., prod, staging)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
  default     = [
    "10.0.0.0/24",
    "10.0.1.0/24"
  ]
}

variable "private_subnet_cidrs" {
  description = "List of private subnet CIDR blocks"
  type        = list(string)
  default     = [
    "10.0.10.0/24",
    "10.0.11.0/24"
  ]
}

variable "container_image" {
  description = "Container image (ECR URI)"
  type        = string
  default     = null
}

variable "container_port" {
  description = "Application container port"
  type        = number
  default     = 5000
}

variable "desired_count" {
  description = "Desired task count for ECS service"
  type        = number
  default     = 2
}

variable "cpu" {
  description = "Task CPU units"
  type        = number
  default     = 256
}

variable "memory" {
  description = "Task memory (MiB)"
  type        = number
  default     = 512
}

variable "health_check_path" {
  description = "ALB health check path"
  type        = string
  default     = "/health"
}

variable "allowed_ingress_cidrs" {
  description = "CIDR ranges allowed to access ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ecr_repo_name" {
  description = "ECR repository name for the application"
  type        = string
  default     = null
}

variable "enable_https" {
  description = "Enable HTTPS listener on ALB"
  type        = bool
  default     = false
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN for HTTPS listener"
  type        = string
  default     = null
}

variable "autoscaling" {
  description = "Autoscaling configuration"
  type = object({
    min_capacity               = number
    max_capacity               = number
    cpu_target_utilization     = number
    memory_target_utilization  = number
  })
  default = {
    min_capacity               = 1
    max_capacity               = 6
    cpu_target_utilization     = 60
    memory_target_utilization  = 70
  }
}

variable "github_owner" {
  description = "GitHub repository owner"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository name"
  type        = string
}

variable "github_branch" {
  description = "GitHub branch to monitor"
  type        = string
  default     = "main"
}

variable "github_token" {
  description = "GitHub personal access token"
  type        = string
  sensitive   = true
}

variable "enable_pipeline" {
  description = "Enable CodePipeline for CI/CD"
  type        = bool
  default     = true
}
