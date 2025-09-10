variable "cluster_name" {
  type    = string
  default = "private-eks-cluster"
}
variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}
variable "worker_sg_https_port" {
  type        = number
  default     = 443
  description = "Port used by worker nodes to communicate with the control plane"
}

variable "worker_sg_egress_cidrs" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "CIDR blocks allowed for egress from worker nodes"
}

variable "worker_sg_protocol" {
  type        = string
  default     = "-1"
  description = "Protocol to allow for intra-node and egress communication"
}
variable "vpc_id" {
  
}