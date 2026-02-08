variable "aws_region" {
  type    = string
  default = "eu-west-3"
}

variable "project" {
  type    = string
  default = "freelance-platform"
}

variable "env" {
  type    = string
  default = "staging"
}

variable "github_repo" {
  type        = string
  description = "GitHub repo in the form owner/repo for OIDC trust"
  default     = "YOUR_GH_ORG_OR_USER/freelance-cloud-devops-platform"
}

variable "eks_version" {
  type    = string
  default = "1.29"
}
