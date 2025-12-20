resource "helm_release" "alb_controller" {
  name       = "aws-load-balancer-controller"
  namespace  = "kube-system"
  repository = "https://aws.github.io/eks-charts"
  chart      = "aws-load-balancer-controller"

  # 기존 values 파일 그대로 사용 가능
  values = [
    file("${path.module}/values/alb-controller.yaml")
  ]

  depends_on = [
    kubernetes_service_account.alb,
    aws_iam_role.alb_controller,
    aws_iam_role_policy_attachment.alb_attach
  ]

  # vpcId 직접 지정
  set {
    name  = "vpcId"
    value = data.aws_eks_cluster.mt_eks.vpc_config[0].vpc_id
  }

  set {
    name  = "clusterName"
    value = data.aws_eks_cluster.mt_eks.name
  }

  set {
    name  = "serviceAccount.create"
    value = "false"
  }

  set {
    name  = "serviceAccount.name"
    value = "aws-load-balancer-controller"
  }

  set {
    name  = "region"
    value = "ap-northeast-2"
  }

  # 선택: 최신 컨테이너 이미지 지정
  set {
    name  = "image.repository"
    value = "602401143452.dkr.ecr.ap-northeast-2.amazonaws.com/amazon/aws-load-balancer-controller"
  }
}