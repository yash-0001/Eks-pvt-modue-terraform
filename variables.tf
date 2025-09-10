variable "aws_region" {
  type    = string
  
}

variable "cluster_name" {
  type    = string
  
}

variable "vpc_cidr" {
  type    = string
  
}

variable "public_subnets_cidrs" {
  type    = list(string)
  
}

variable "private_subnets_cidrs" {
  type    = list(string)
  
}

variable "availability_zones" {
  type    = list(string)
  
}

variable "node_group_instance_types" {
  type    = list(string)
  
}

variable "node_group_desired" {
  type    = number
  
}

variable "node_group_min" {
  type    = number
  
}

variable "node_group_max" {
  type    = number
  
}

variable "cluster_version" {
  type    = string
  
}

variable "interface_endpoint_port" {
  type        = number
  description = "Port to allow for VPC interface endpoints (typically 443 for HTTPS)"
}
variable "egress_cidr_blocks" {
  type        = list(string)
  description = "CIDR blocks allowed for egress traffic from endpoint security group"
}

variable "worker_sg_https_port" {
  type        = number
  description = "Port used by worker nodes to communicate with the control plane"
}

variable "worker_sg_egress_cidrs" {
  type        = list(string)
  description = "CIDR blocks allowed for egress from worker nodes"
}

variable "worker_sg_protocol" {
  type        = string
  description = "Protocol to allow for intra-node and egress communication"
}

variable "private_subnet_ids" { type = list(string) }
variable "cluster_role_arn" {}
variable "node_role_arn" {}

variable "instance_type" {
  
}
variable "public_subnet_id" {
  
}

variable "key_name" {
  
}
variable "ami_id" {
  
}
