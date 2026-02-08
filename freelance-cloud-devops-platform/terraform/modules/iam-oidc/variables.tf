variable "name" { type = string }
variable "github_repo" { type = string }
variable "oidc_provider_arn" { type = string }
variable "oidc_issuer_url" { type = string }
variable "ecr_repo_arn" { type = string }
variable "tags" { type = map(string) }
