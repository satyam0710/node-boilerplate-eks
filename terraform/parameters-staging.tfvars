name                       = "demo-app"
environment                = "staging"
region                     = "us-east-1"
cidr_block                 = "10.0.0.0/16"
public_subnet_cidr_blocks  = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
private_subnet_cidr_blocks = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
azs                        = ["us-east-1a", "us-east-1b", "us-east-1c"]
tags                       = {}
public_subnet_tags = {
  "kubernetes.io/role/elb"                         = "1"
  "kubernetes.io/cluster/demo-app-cluster-staging" = "shared"
}
private_subnet_tags = {
  "kubernetes.io/role/internal-elb"                = "1"
  "kubernetes.io/cluster/demo-app-cluster-staging" = "shared"
}

# EKS
eks_cluster_name = "demo-app-cluster-staging"

app_nodegroup_ami_type       = "AL2023_x86_64_STANDARD"
app_node_group_instance_type = ["t3.medium"]
app_node_group_capacity_type = "ON_DEMAND"
app_node_group_disk_size     = 20
app_node_group_desired       = 3
app_node_group_max           = 3
app_node_group_min           = 1

runner_node_group_ami_type      = "AL2023_x86_64_STANDARD"
runner_node_group_instance_type = ["t3.medium"]
runner_node_group_capacity_type = "SPOT"
runner_node_group_disk_size     = 20
runner_node_group_desired       = 1
runner_node_group_max           = 2
runner_node_group_min           = 1

aws_load_balancer_controller_ecr_image = "569144120749.dkr.ecr.us-west-2.amazonaws.com/amazon/aws-load-balancer-controller"

# Route53
hosted_zone_name       = "clouddemo.top"
app_domain             = "app.clouddemo.top"
grafana_domain         = "grafana.louddemo.top"
app_aws_lb_url         = "demo-app-service-352058645.us-east-1.elb.amazonaws.com"
grafana_app_aws_lb_url = "grafana-alb-651979502.us-east-1.elb.amazonaws.com"

#Helm
cert_release_name          = "cert-release"
cert_chart_name            = "cert-manager"
create_namespace           = true
cert_repository_name       = "https://charts.jetstack.io"
cert_namespace             = "cert-manager"
custom_resource_definition = "installCRDs"
enable_crd                 = true
runner_release_name        = "arc"
runner_chart_name          = "actions-runner-controller"
runner_repo_name           = "https://actions-runner-controller.github.io/actions-runner-controller"
runner_namespace           = "actions-runner-system"
auth_create                = "authSecret.create"
auth_create_or_not         = true
auth_token                 = "authSecret.github_token"
github_token               = "1234567890"

# RDS
db_username                       = "admin"
db_password                       = "demoapp123"
db_host                           = "demo-app-staging.cluster-c8dyga48mr4q.us-east-1.rds.amazonaws.com"
db_port                           = "3306"
db_name                           = "test_db"
engine                            = "aurora-mysql"
engine_version                    = "8.0"
instance_class                    = "db.t3.medium"
publicly_accessible               = true
autoscaling_enabled               = false
autoscaling_min_capacity          = 1
autoscaling_max_capacity          = 2
autoscaling_target_cpu            = 70
db_subnet_group_name              = "rds-subnet-group"
create_db_cluster_parameter_group = true
db_cluster_parameter_group_name   = "staging-db-parameter-group"
create_db_parameter_group         = true
