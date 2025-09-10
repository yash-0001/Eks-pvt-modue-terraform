# VPC Module

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr              = var.vpc_cidr
  public_subnets_cidrs = var.public_subnets_cidrs
  private_subnets_cidrs = var.private_subnets_cidrs
  availability_zones    = var.availability_zones
}

# IAM Module
module "iam" {
  source       = "./modules/iam"
  cluster_name = var.cluster_name
}

# EKS Module

module "eks" {
  source = "./modules/eks"

  cluster_name              = var.cluster_name
  cluster_version           = var.cluster_version
  aws_region                = var.aws_region
  
  node_group_desired        = var.node_group_desired
  node_group_min            = var.node_group_min
  node_group_max            = var.node_group_max
  node_group_instance_types = var.node_group_instance_types
}
