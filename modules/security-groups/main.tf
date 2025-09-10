resource "aws_security_group" "workers" {
  name        = "${var.cluster_name}-workers-sg"
  description = "Security group for EKS worker nodes"
  vpc_id      = var.vpc_id

  # allow nodes to talk to each other
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = var.worker_sg_protocol
    self        = true
    description = "Allow intra-node communication"
  }

  # allow nodes to talk to cluster control plane (port 443)
  ingress {
    from_port   = var.worker_sg_https_port
    to_port     = var.worker_sg_https_port
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
    description = "Allow nodes to reach control plane"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = var.worker_sg_protocol
    cidr_blocks = var.worker_sg_egress_cidrs
  }

  tags = { Name = "${var.cluster_name}-workers-sg" }
}