data "aws_iam_policy_document" "eks_cluster_assume_role" {
  statement {
    effect = "Allow"

    principals {

      type        = "Service"
      identifiers = ["eks.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "eks_cluster" {
  name               = "${var.cluster_name}-cluster-role"
  assume_role_policy = data.aws_iam_policy_document.eks_cluster_assume_role.json

  tags = local.common_tags
}



resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
  role       = aws_iam_role.eks_cluster.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}


data "aws_iam_policy_document" "eks_node_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "eks_node" {
  name               = "${var.cluster_name}-node-role"
  assume_role_policy = data.aws_iam_policy_document.eks_node_assume_role.json

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "eks_worker_node" {
  role       = aws_iam_role.eks_node.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}

resource "aws_iam_role_policy_attachment" "eks_ecr_pull" {
  role       = aws_iam_role.eks_node.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly"
}

resource "aws_iam_role_policy_attachment" "eks_cni" {
  role       = aws_iam_role.eks_node.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}



# Adding a developer user
# 1. Create the IAM developer user
resource "aws_iam_user" "developer" {
  name = "eks-developer"
}

# 2. Create the developer IAM role

resource "aws_iam_role" "developer" {

  name = "developer-eks-access-role"

  assume_role_policy = jsonencode({

    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        AWS = aws_iam_user.developer.arn
      }

      Action = "sts:AssumeRole"
    }]
  })
}

# 3. Allow the user to assume the role
resource "aws_iam_policy" "developer_assume_role" {

  name = "DeveloperAssumeEKSRole"

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = ["sts:AssumeRole"]

      Resource = aws_iam_role.developer.arn
    }]
  })
}

# Attach the policy
resource "aws_iam_user_policy_attachment" "developer_assume_role" {
  user       = aws_iam_user.developer.name
  policy_arn = aws_iam_policy.developer_assume_role.arn
}
