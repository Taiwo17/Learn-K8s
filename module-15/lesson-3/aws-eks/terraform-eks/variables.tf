variable "aws_region" {
  description = "AWS Region where the EKS environment will be created"
  type        = string
  default     = "eu-north-1"
}

variable "cluster_name" {
  description = "Name of EKS cluster"
  type        = string
  default     = "learning eks"
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version supported in the selected Region"
  type        = string
  default     = "1.37"
}

variable "admin_cidr" {
  description = "Public IPv4 CIDR allowed to reach the EKS public API endpoint"
  type        = string
  default     = "105.113.89.63/32"

  validation {
    condition     = can(cidrnetmask(var.admin_cidr))
    error_message = "admin_cidr must be a valid IPv4 CIDR, for example 203.0.113.10/32."
  }
}

variable "vpc_cidr" {
  description = "IPv4 CIDR for the EKS VPC"
  type        = string
  default     = "10.20.0.0/16"

}


variable "public_subnet_cidrs" {
  description = "CIDR ranges for the two public subnets"
  type        = list(string)
  default     = ["10.20.0.0/24", "10.20.1.0/24"]

  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "This learning configuration expects exactly two public subnet CIDRs."
  }
}


variable "private_subnet_cidrs" {
  description = "CIDR ranges for the two private EKS subnets"
  type        = list(string)
  default     = ["10.20.16.0/20", "10.20.32.0/20"]

  validation {
    condition     = length(var.private_subnet_cidrs) == 2
    error_message = "This learning configuration expects exactly two private subnet CIDRs."
  }
}


variable "node_instance_types" {
  description = "EC2 instance types for the managed node group"
  type        = list(string)
  default     = ["t3.small"]
}

variable "node_desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 1
}

variable "node_min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 2
}


