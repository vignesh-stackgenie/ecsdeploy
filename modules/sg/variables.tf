variable "name_prefix" {
  description = "Name prefix"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "allowed_ingress_cidrs" {
  description = "CIDRs allowed to reach ALB"
  type        = list(string)
}

variable "container_port" {
  description = "Container port for ECS tasks"
  type        = number
}
