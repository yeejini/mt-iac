
#########################
# 2. 서브넷
#########################
# Public Subnet (Bastion / ArgoCD / Monitoring)
resource "aws_subnet" "mt-public-subnet-2a" {
  vpc_id                  = aws_vpc.mt-vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-northeast-2a"
  map_public_ip_on_launch = true

  tags = {
    Name       = "mt-public-subnet-2a"
    created-by = "terraform"
    service    = "bastion-argocd-monitoring"
  }
}


##############################
# MySQL Private Subnet
##############################

resource "aws_subnet" "mt-db-private-subnet-2a" {
  vpc_id            = aws_vpc.mt-vpc.id
  cidr_block        = "10.0.30.0/24"  # 기존 10.0.10.0/24, 10.0.20.0/24와 겹치지 않게
  availability_zone = "ap-northeast-2a"

  tags = {
    Name                             = "mt-db-private-subnet-2a"
  }
}
