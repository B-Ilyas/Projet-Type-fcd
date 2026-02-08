output "ecr_repository_url" {
  value = module.ecr.repository_url
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "oidc_role_arn_github_actions" {
  value = module.iam_oidc.role_arn
}
