provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "kubernetes-learning"
      Environment = "learning"
      ManagedBy   = "Terraform"
    }
  }
}
