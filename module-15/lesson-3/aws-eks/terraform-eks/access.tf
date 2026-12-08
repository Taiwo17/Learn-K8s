# 4. Configure the EKS Access Entry - Coming from iam.tf for the developer role
resource "aws_eks_access_entry" "developer" {
  cluster_name = aws_eks_cluster.main.name
  #   principal_arn = var.developer_role_arn
  principal_arn = aws_iam_role.developer.arn
  type          = "STANDARD"
}

# 5. Associate the namespace access policy

resource "aws_eks_access_policy_association" "developer_view" {
  cluster_name = aws_eks_cluster.main.name

  # Reference the Access Entry, not the IAM role directly
  principal_arn = aws_eks_access_entry.developer.principal_arn

  policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"

  access_scope {
    type       = "namespace"
    namespaces = ["development"]
  }
}
