variable "availability_zones" {
  type    = list(string)
  default = [] # default empty = auto-pick from data source
}

variable "cluster_name" {
  type    = string
  default = "private-eks-cluster"
}
variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}
variable "public_subnets_cidrs" {
  type    = list(string)
  default = ["10.10.1.0/24", "10.10.2.0/24"]
}
variable "private_subnets_cidrs" {
  type    = list(string)
  default = ["10.10.11.0/24", "10.10.12.0/24"]
}
