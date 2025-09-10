variable "aws_region" {
  type    = string
  default = "us-west-1" # change as needed
}
variable "cluster_name" {
  type    = string
  default = "private-eks-cluster"
}
variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}