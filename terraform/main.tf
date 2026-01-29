module "vpc" {
  source                     = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/vpc?ref=eks-module-aws"
  name                       = "${var.name}-${var.environment}"
  region                     = var.region
  cidr_block                 = var.cidr_block
  private_subnet_cidr_blocks = var.private_subnet_cidr_blocks
  public_subnet_cidr_blocks  = var.public_subnet_cidr_blocks
  azs                        = var.azs
  environment                = var.environment
  tags                       = var.tags
  public_subnet_tags         = var.public_subnet_tags
  private_subnet_tags        = var.private_subnet_tags
}

module "kubernetes" {
  source                                 = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/eks?ref=eks-module-aws"
  name                                   = var.name
  vpc_id                                 = module.vpc.id
  subnet_ids                             = module.vpc.private_subnet_ids
  environment                            = var.environment
  eks_cluster_name                       = var.eks_cluster_name
  vpc_cni_version                        = var.vpc_cni_version
  coredns_version                        = var.coredns_version
  kube_proxy_version                     = var.kube_proxy_version
  app_node_group_ami_type                = var.app_node_group_ami_type
  app_node_group_instance_type           = var.app_node_group_instance_type
  app_node_group_capacity_type           = var.app_node_group_capacity_type
  app_node_group_disk_size               = var.app_node_group_disk_size
  app_node_group_desired                 = var.app_node_group_desired
  app_node_group_max                     = var.app_node_group_max
  app_node_group_min                     = var.app_node_group_min
  runner_node_group_ami_type             = var.runner_node_group_ami_type
  runner_node_group_instance_type        = var.runner_node_group_instance_type
  runner_node_group_capacity_type        = var.runner_node_group_capacity_type
  runner_node_group_disk_size            = var.runner_node_group_disk_size
  runner_node_group_desired              = var.runner_node_group_desired
  runner_node_group_max                  = var.runner_node_group_max
  runner_node_group_min                  = var.runner_node_group_min
  aws_load_balancer_controller_ecr_image = var.aws_load_balancer_controller_ecr_image
}

module "secrets-manager" {
  source      = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/secrets-manager?ref=eks-module-aws"
  name        = var.name
  environment = var.environment
  db_username = var.db_username
  db_password = var.db_password
  db_host     = var.db_host
  db_port     = var.db_port
  db_name     = var.db_name
  db_region   = var.region
}

module "ecr" {
  source      = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/ecr?ref=eks-module-aws"
  name        = var.name
  environment = var.environment
}

module "route53" {
  source                 = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/route53?ref=eks-module-aws"
  environment            = var.environment
  hosted_zone_name       = var.hosted_zone_name
  app_domain             = var.app_domain
  app_aws_lb_url         = var.app_aws_lb_url
  grafana_app_aws_lb_url = var.grafana_app_aws_lb_url
}

module "acm" {
  source         = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/acm?ref=eks-module-aws"
  environment    = var.environment
  hosted_zone_id = module.route53.hosted_zone_id
  app_domain     = var.app_domain
  app_aws_lb_url = var.app_aws_lb_url
}

module "rds" {
  source = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/rds?ref=eks-module-aws"

  db_name                                 = "${var.name}-${var.environment}"
  db_cluster_identifier                   = "${var.name}-${var.environment}"
  region                                  = var.region
  environment                             = var.environment
  db_engine                               = var.db_engine
  db_engine_version                       = var.db_engine_version
  db_username                             = module.secrets-manager.db_username
  db_password                             = module.secrets-manager.db_password
  db_instance_class                       = var.db_instance_class
  db_publicly_accessible                  = var.db_publicly_accessible
  db_preferred_backup_window              = var.db_preferred_backup_window
  db_autoscaling_enabled                  = var.db_autoscaling_enabled
  db_autoscaling_min_capacity             = var.db_autoscaling_min_capacity
  db_autoscaling_max_capacity             = var.db_autoscaling_max_capacity
  db_autoscaling_target_cpu               = var.db_autoscaling_target_cpu
  vpc_id                                  = module.vpc.id
  db_subnet_group_name                    = var.db_subnet_group_name
  create_db_cluster_parameter_group       = var.create_db_cluster_parameter_group
  db_cluster_parameter_group_name         = var.db_cluster_parameter_group_name
  create_db_parameter_group               = var.create_db_parameter_group
  db_parameter_group_name                 = var.db_parameter_group_name
  create_db_cluster_activity_stream       = var.create_db_cluster_activity_stream
  db_manage_master_user_password          = var.db_manage_master_user_password
  db_manage_master_user_password_rotation = var.db_manage_master_user_password_rotation
  db_backup_retention_period              = var.db_backup_retention_period
  db_iam_database_authentication_enabled  = var.db_iam_database_authentication_enabled
  private_subnet_ids                      = module.vpc.private_subnet_ids
  db_proxy_name                           = "${var.name}-${var.db_proxy_name}-${var.environment}"
  db_iam_role_name                        = var.db_iam_role_name
  db_target_role                          = var.db_target_role
  secret_arn                              = module.secrets-manager.secrets_arn
  db_engine_family                        = var.db_engine_family
  db_debug_logging                        = var.db_debug_logging
  target_db_cluster                       = var.target_db_cluster
  eks_cluster_endpoint                    = module.kubernetes.cluster_oidc_issuer_url
  eks_security_group_ids                  = module.kubernetes.eks_security_group_ids
}

module "github-runner" {
  source                            = "git::ssh://git@github.com:satyam0710/terraform-aws-modules.git//terraform/modules/aws/github-runner?ref=eks-module-aws"
  environment                       = var.environment
  region                            = var.region
  eks_cluster_name                  = module.kubernetes.eks_cluster_name
  eks_cluster_endpoint              = module.kubernetes.eks_cluster_endpoint
  eks_cluster_certificate_authority = module.kubernetes.eks_cluster_certificate_authority
  node_role_arn                     = ["${module.kubernetes.node_role_arn}"]
  eks_cluster_id                    = ["${module.kubernetes.cluster_id}"]
  eks_oidc_issuer_url               = module.kubernetes.eks_oidc_issuer_url
  cert_release_name                 = var.cert_release_name
  cert_chart_name                   = var.cert_chart_name
  create_namespace                  = var.create_namespace
  cert_repository_name              = var.cert_repository_name
  cert_namespace                    = var.cert_namespace
  custom_resource_definition        = var.custom_resource_definition
  enable_crd                        = var.enable_crd
  runner_release_name               = var.runner_release_name
  runner_chart_name                 = var.runner_chart_name
  runner_repo_name                  = var.runner_repo_name
  runner_namespace                  = var.runner_namespace
  auth_create                       = var.auth_create
  auth_create_or_not                = var.auth_create_or_not
  auth_token                        = var.auth_token
  github_token                      = var.github_token
}
