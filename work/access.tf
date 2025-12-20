// ...existing code...
data "aws_caller_identity" "current" {}

resource "aws_iam_role" "cluster_admin" {
  name = "mt-eks-cluster-admin"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          AWS = data.aws_caller_identity.current.arn
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
#   lifecycle {
#     prevent_destroy = true  # 이 Role은 terraform destroy로 삭제 불가
#   }
}

resource "aws_eks_access_entry" "cluster_admin" {
  cluster_name  = aws_eks_cluster.mt_eks.name
  principal_arn = aws_iam_role.cluster_admin.arn
}

resource "aws_eks_access_policy_association" "cluster_admin_assoc" {
  cluster_name  = aws_eks_cluster.mt_eks.name
  principal_arn = aws_iam_role.cluster_admin.arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }
}

resource "aws_iam_role_policy_attachment" "cluster_admin_attach" {
  role       = aws_iam_role.cluster_admin.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
