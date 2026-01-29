variable "name" {
  default     = "demo-app"
  type        = string
  description = "Stack Name"
}

variable "environment" {
  type        = string
  description = "Name of environment"
  default = "staging"
}

variable "region" {
  default     = "us-east-1"
  type        = string
  description = "Region of the VPC"
}

variable "cidr_block" {
  default     = "10.0.0.0/16"
  type        = string
  description = "CIDR block for the VPC"
}

variable "public_subnet_cidr_blocks" {
  default     = ["10.0.0.0/24", "10.0.2.0/24"]
  type        = list(any)
  description = "List of public subnet CIDR blocks"
}

variable "private_subnet_cidr_blocks" {
  default     = ["10.0.1.0/24", "10.0.3.0/24"]
  type        = list(any)
  description = "List of private subnet CIDR blocks"
}

variable "public_subnet_tags" {
  default     = {}
  type        = map(string)
  description = "Extra tags to attach to the Public subnets"
}
variable "private_subnet_tags" {
  default     = {}
  type        = map(string)
  description = "Extra tags to attach to the Private subnets"
}

variable "private_subnet_ids" {
  description = "Configuration for the node group VPC"
  type        = any
  default     = [""]
}

variable "azs" {
  default     = ["us-east-1a", "us-east-1b"]
  type        = list(any)
  description = "List of availability zones"
}

variable "tags" {
  default     = {}
  type        = map(string)
  description = "Extra tags to attach to the VPC resources"
}

variable "eks_cluster_name" {
  description = "Name for the EKS cluster"
  type        = string
  default     = "development-eks"
}



variable "vpc_cni_version" {
  description = "VPC CNI addon version"
  type        = string
  default     = null
}

variable "coredns_version" {
  description = "CoreDNS addon version"
  type        = string
  default     = null
}

variable "kube_proxy_version" {
  description = "Kube Proxy addon version"
  type        = string
  default     = null
}

variable "aws_ebs_csi_driver_version" {
  description = "AWS EBS CSI Driver addon version"
  type        = string
  default     = null 
}

variable "image_tag_version" {
  description = "AWS LoadBalancer controller imager tag version"
  type        = string
  default     = "v2.4.2"
}

variable "aws_load_balancer_controller_ecr_image" {
  description = "AWS LoadBalancer controller ECR Image"
  type        = string
  default     = ""
}

variable "app_node_group_name" {
  description = "The name of the EKS node group"
  type        = string
  default     = "demo-app-node-group"
}

variable "app_node_group_instance_type" {
  description = "List of EC2 instance types for the node group"
  type        = list(string)
  default     = ["t3.small"]
}

variable "app_node_group_desired" {
  description = "Desired number of nodes in the node group"
  type        = number
  default     = 1
}

variable "app_node_group_max" {
  description = "Maximum number of nodes in the node group"
  type        = number
  default     = 3
}

variable "app_node_group_min" {
  description = "Minimum number of nodes in the node group"
  type        = number
  default     = 1
}

variable "app_node_group_ami_type" {
  type        = string
  description = "ami-type of the ec2 which acts as as worker node"
  default     =  "AL2023_x86_64_STANDARD"
}

variable "app_node_group_capacity_type" {
  type        = string
  description = "Capacity type required"
  default     = "ON_DEMAND"
}

variable "app_node_group_disk_size" {
  type        = number
  description = "disk size reuired for the worker nodes"
  default     = 20
}

variable "runner_node_group_name" {
  description = "The name of the EKS node group"
  type        = string
  default     = "demo-github-runner-node-group"
}

variable "runner_node_group_desired" {
  type        = number
  description = "number of worker node required"
  default     = 1
}

variable "runner_node_group_max" {
  type        = number
  description = "maximum number of worker node required"
  default     = 1
}

variable "runner_node_group_min" {
  type        = number
  description = " mininum number of worker node required"
  default     = 1
}

variable "runner_node_group_ami_type" {
  type        = string
  description = "ami-type of the ec2 which acts as as worker node"
  default     = "AL2023_x86_64_STANDARD"
}

variable "runner_node_group_capacity_type" {
  type        = string
  description = "capacity type required"
  default     = "ON_DEMAND"
}

variable "runner_node_group_disk_size" {
  type        = number
  description = "disk size reuired for the worker nodes"
  default     = 20
}

variable "runner_node_group_instance_type" {
  description = "instance type of ec2 which acts as a worker nodes"
  type        = list(string)
  default     = ["t3.small"]
}

variable "db_username" {
  description = "The username for the database"
  type        = string
}

variable "db_password" {
  description = "The database password"
  type        = string
}

variable "db_host" {
  description = "The database cluster endpoint"
  type        = string
}

variable "db_port" {
  description = "The database port"
  type        = string
}

variable "db_name" {
  description = "The database name"
  type        = string
}

variable "app_aws_lb_url" {
  description = "AWS Loadbalancer endpoint"
  type        = string
  default     = ""
}

variable "grafana_app_aws_lb_url" {
  description = "Grafana AWS Loadbalancer endpoint"
  type        = string
  default     = ""
}

variable "app_domain" {
  description = "App domain name"
  type        = string
  default     = "app.clouddemo.top"
}

variable "grafana_domain" {
  description = "grafana domain name"
  type        = string
  default     = "grafana.clouddemo.top"
}

variable "hosted_zone_name" {
  description = "Route53 hosted zone name"
  type        = string
  default     = "clouddemo.top"
}

variable "cert_release_name" {
  type        = string
  description = "release name of cert-manager"
  default     = "cert-release"
}

variable "cert_chart_name" {
  type        = string
  description = "chart name"
  default     = "cert-manager"
}

variable "create_namespace" {
  type        = bool
  description = "enabling namespace"
  default     = true
}

variable "cert_repository_name" {
  type        = string
  description = "repository name of cert-manager"
  default     = "https://charts.jetstack.io"
}

variable "cert_namespace" {
  type        = string
  description = "namespace in which cert-manager is working"
  default     = "cert-manager"
}

variable "custom_resource_definition" {
  type        = string
  description = "custom reourec definition"
  default     = "installCRDs"
}

variable "enable_crd" {
  type        = bool
  description = "install crd yes or no"
  default     = true
}

variable "runner_release_name" {
  type        = string
  description = "runner release name for action runner controller"
  default     = "arc"
}

variable "runner_chart_name" {
  type        = string
  description = "chart name of action-runner-controller"
  default     = "actions-runner-controller"
}

variable "runner_repo_name" {
  type        = string
  description = "runner repo where chart is going to be installed"
  default     = "https://actions-runner-controller.github.io/actions-runner-controller"
}

variable "runner_namespace" {
  type        = string
  description = "namespace in which arc is working"
  default     = "actions-runner-system"
}

variable "auth_token" {
  type        = string
  description = "authorization type"
  default     = "authSecret.github_token"
}

variable "github_token" {
  type        = string
  description = "github personal access token"
}

variable "auth_create" {
  type        = string
  default     = "authSecret.create"
  description = "it allow us to create secret or not"
}

variable "auth_create_or_not" {
  type        = bool
  default     = true
  description = "it will create secret after enabling it otherwise it will not create secret"
}

# RDS
variable "db_engine" {
  type    = string
  default = "aurora-mysql"
}

variable "db_cluster_identifier" {
  type    = string
  default = "demo-app"
}

variable "db_engine_version" {
  type    = string
  default = "8.0"
}

variable "db_publicly_accessible" {
  type    = bool
  default = true
}

variable "db_preferred_backup_window" {
  description = "The daily time range during which automated backups are created if automated backups are enabled using the `backup_retention_period` parameter. Time in UTC"
  type        = string
  default     = "02:00-03:00"
}

variable "db_autoscaling_enabled" {
  type    = bool
  default = false
}

variable "db_autoscaling_min_capacity" {
  type    = number
  default = 1
}

variable "db_autoscaling_max_capacity" {
  type    = number
  default = 2

}
variable "db_autoscaling_target_cpu" {
  type    = number
  default = 70
}

variable "db_subnet_group_name" {
  type    = string
  default = "rds-subnet-group"
}

variable "create_db_cluster_parameter_group" {
  type    = bool
  default = true
}
variable "db_cluster_parameter_group_name" {
  type    = string
  default = "dbc-parameter"
}
variable "create_db_parameter_group" {
  type    = bool
  default = true
}
variable "db_parameter_group_name" {
  type    = string
  default = "dbp-group"
}

variable "create_db_cluster_activity_stream" {
  type    = bool
  default = false

}

variable "db_manage_master_user_password" {
  type    = bool
  default = false
}

variable "db_manage_master_user_password_rotation" {
  type    = bool
  default = false
}

variable "db_backup_retention_period" {
  type    = number
  default = 7
}

variable "db_iam_database_authentication_enabled" {
  type    = bool
  default = true

}

variable "db_proxy_name" {
  type    = string
  default = "rds-proxy"
}

variable "db_iam_role_name" {
  type    = string
  default = "proxyrole"
}

variable "db_target_role" {
  type    = string
  default = "READ_ONLY"
}

variable "db_engine_family" {
  type    = string
  default = "MYSQL"
}

variable "db_debug_logging" {
  type    = bool
  default = true
}

variable "target_db_cluster" {
  type    = bool
  default = true
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.medium"
}
