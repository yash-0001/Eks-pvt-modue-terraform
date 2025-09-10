variable "cluster_name" {
  type    = string
  default = "private-eks-cluster"
}
variable "cluster_version" {
  type    = string
  default = "1.28"
}
variable "aws_region" {
  type    = string
  default = "us-west-1" # change as needed
}
variable "private_subnet_ids" {
   type = list(string) 
   }

variable "cluster_role_arn" {

}

variable "node_role_arn" {

}

variable "node_group_desired" {
  type    = number
  default = 2
}

variable "node_group_min" {
  type    = number
  default = 1
}

variable "node_group_max" {
  type    = number
  default = 3
}
variable "node_group_instance_types" {
  type    = list(string)
  default = ["t2.medium"]
}

variable "private_subnets_cidrs" {
  type    = list(string)
  default = ["10.10.11.0/24", "10.10.12.0/24"]
}

variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}
variable "depends_on_eks" {
  type    = list(any)
  default = []
}