aws_region   = "us-east-1"
project_name = "flaskapp"
environment  = "test"

vpc_cidr = "10.20.0.0/16"

public_subnet_cidrs = [
  "10.20.0.0/24",
  "10.20.1.0/24"
]

private_subnet_cidrs = [
  "10.20.10.0/24",
  "10.20.11.0/24"
]

container_port = 8080

health_check_path = "/health"

allowed_ingress_cidrs = ["0.0.0.0/0"]

ecr_repo_name = "flaskapp-repo"

# enable_https = true
# acm_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"

autoscaling = {
  min_capacity               = 1
  max_capacity               = 6
  cpu_target_utilization     = 60
  memory_target_utilization  = 70
}

# GitHub configuration for CodePipeline
github_owner = "vignesh-stackgenie"
github_repo  = "flaskapp"
github_branch = "main"
github_token = ""

# Enable/disable pipeline
enable_pipeline = true
