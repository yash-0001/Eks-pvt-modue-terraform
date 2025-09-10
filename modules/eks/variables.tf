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
