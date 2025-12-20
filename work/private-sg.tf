#############################
# DB Security Group
#############################
resource "aws_security_group" "mt-db_sg" {

  name   = "mt-db-sg"
  vpc_id = aws_vpc.mt-vpc.id
   # SSH - Bastion only
  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.public-sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

resource "aws_security_group_rule" "mysql_from_eks" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  security_group_id         = aws_security_group.mt-db_sg.id
  source_security_group_id = data.aws_security_group.eks_cluster_sg.id
}



output "mt_db_sg_id" {
  value = aws_security_group.mt-db_sg.id
}


# EKS bastion Security Group
resource "aws_security_group" "eks-bastion_sg" {
  name        = "eks-bastion-sg"
  description = "SSH access for EKS bastion"
  vpc_id      = aws_vpc.mt-vpc.id

  ingress {
  description = "SSH from my PC"
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}