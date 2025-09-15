locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

module "vpc" {
  source               = "./modules/vpc"
  name_prefix          = local.name_prefix
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "sg" {
  source               = "./modules/sg"
  name_prefix          = local.name_prefix
  vpc_id               = module.vpc.vpc_id
  allowed_ingress_cidrs = var.allowed_ingress_cidrs
  container_port       = var.container_port
}

module "ecr" {
  source          = "./modules/ecr"
  repository_name = coalesce(var.ecr_repo_name, "${local.name_prefix}-repo")
}

module "iam" {
  source      = "./modules/iam"
  name_prefix = local.name_prefix
}

module "alb" {
  source            = "./modules/alb"
  name_prefix       = local.name_prefix
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id         = module.sg.alb_sg_id
  container_port    = var.container_port
  health_check_path = var.health_check_path
  enable_https      = var.enable_https
  acm_certificate_arn = var.acm_certificate_arn
}

module "ecs" {
  source                 = "./modules/ecs"
  name_prefix            = local.name_prefix
  vpc_id                 = module.vpc.vpc_id
  private_subnet_ids     = module.vpc.private_subnet_ids
  ecs_tasks_sg_id        = module.sg.ecs_tasks_sg_id
  task_execution_role_arn = module.iam.task_execution_role_arn
  task_role_arn          = module.iam.task_role_arn
  container_image        = var.container_image
  container_port         = var.container_port
  desired_count          = var.desired_count
  cpu                    = var.cpu
  memory                 = var.memory
  target_group_arn       = module.alb.target_group_arn
  autoscaling            = var.autoscaling
}

module "pipeline" {
  count = var.enable_pipeline ? 1 : 0
  source = "./modules/pipeline"
  
  name_prefix          = local.name_prefix
  github_owner         = var.github_owner
  github_repo          = var.github_repo
  github_branch        = var.github_branch
  github_token         = var.github_token
  ecr_repository_url   = module.ecr.repository_url
  ecs_cluster_name     = module.ecs.cluster_id
  ecs_service_name     = module.ecs.service_name
  aws_region           = var.aws_region
  container_port       = var.container_port
}
