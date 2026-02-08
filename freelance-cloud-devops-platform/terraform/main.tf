module "network" {
  source  = "./modules/network"
  name    = local.name
  region  = var.aws_region
  tags    = local.tags
}

module "ecr" {
  source = "./modules/ecr"
  name   = local.name
  tags   = local.tags
}

module "eks" {
  source          = "./modules/eks"
  name            = local.name
  eks_version     = var.eks_version
  vpc_id          = module.network.vpc_id
  private_subnets  = module.network.private_subnet_ids
  tags            = local.tags
}

module "iam_oidc" {
  source      = "./modules/iam-oidc"
  name        = local.name
  github_repo = var.github_repo

  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_issuer_url   = module.eks.oidc_issuer_url

  ecr_repo_arn = module.ecr.repository_arn
  tags         = local.tags
}
