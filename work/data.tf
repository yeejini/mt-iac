data "aws_security_group" "eks_cluster_sg" {
  id = aws_eks_cluster.mt_eks.vpc_config[0].cluster_security_group_id
}
