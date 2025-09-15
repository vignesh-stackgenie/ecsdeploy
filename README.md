# ecsdeploy
Deploy a flask application on AWS ECS

# ECS Flask App Infra (Terraform)

This Terraform configuration provisions AWS infrastructure to run a Flask application on ECS Fargate with an ALB and supporting resources.

Includes:
- VPC with public/private subnets, per-AZ NAT gateways, and routing
- Security groups for ALB and ECS tasks
- ECR repository (scan on push + lifecycle)
- IAM roles for ECS task execution and the task itself
- Application Load Balancer with HTTP and optional HTTPS
- ECS cluster, task definition, service, CloudWatch Logs
- Target-tracking autoscaling on CPU and memory

## Usage

1. Copy `terraform.tfvars.example` to `terraform.tfvars` and edit values:
```bash
cp terraform.tfvars.example terraform.tfvars
```

2. Initialize and apply:
```bash
terraform init
terraform plan
terraform apply
```

3. Build and push your image to ECR (if you didn't provide `container_image`):
- Get repo URL from output `ecr_repository_url`
- Authenticate and push your Flask app image tagged as `latest` or a specific tag.
- Update `container_image` in `terraform.tfvars` with the pushed image URI if needed.

## Variables

See `variables.tf` for all inputs. Common ones:
- `aws_region`: AWS region
- `project_name`: Name prefix for resources
- `environment`: Environment tag (e.g., prod)
- `vpc_cidr`, `public_subnet_cidrs`, `private_subnet_cidrs`
- `container_port`: Flask port (default 5000)
- `health_check_path`: default `/health`
- `enable_https` and `acm_certificate_arn` to enable HTTPS listener

## Outputs

- `alb_dns_name`: Public DNS of ALB
- `ecr_repository_url`: ECR repository to push images
- `ecs_cluster_id`, `ecs_service_name`

## CI/CD Pipeline

This infrastructure includes a CodePipeline with CodeBuild for automated CI/CD:

1. **CI Stage**: Builds Docker image and pushes to ECR
2. **CD Stage**: Deploys new image to ECS service

### Pipeline Setup

1. Create a GitHub Personal Access Token with `repo` permissions
2. Update `terraform.tfvars` with your GitHub details:
   ```hcl
   github_owner = "your-github-username"
   github_repo  = "your-flask-repo"
   github_token = "your-github-token"
   ```

3. The pipeline will automatically trigger on pushes to the specified branch

### Sample Application

The infrastructure initially deploys with a sample nginx image. Once you push your Flask application code to the GitHub repository, the pipeline will:

1. Build your Docker image using your `Dockerfile`
2. Push the image to ECR
3. Deploy the new image to ECS

### Application Structure

Your GitHub repository should include:
- `Dockerfile` - Container build instructions
- `requirements.txt` - Python dependencies  
- `app.py` - Flask application
- `buildspec.yml` - CodeBuild build instructions (or use the provided one)

## Notes

- The ECS service runs in private subnets; outbound traffic uses NAT gateways.
- ALB deletion protection is enabled; disable if you need to destroy quickly.
- Security groups allow ALB from `allowed_ingress_cidrs` (default 0.0.0.0/0) and ALB-to-tasks on the container port.
- The pipeline uses GitHub webhooks for automatic triggering on code changes.
