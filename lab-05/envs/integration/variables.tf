variable "docker_host" {
  type        = string
  description = "Docker endpoint, set by the workflow (TF_VAR_docker_host)."
}

variable "image" {
  type        = string
  description = "The image by digest. The SAME value reaches both environments."
}

variable "edge_network" {
  type        = string
  description = "The shared network created by ../../edge."
  default     = "catshop-edge"
}

variable "db_password" {
  type        = string
  description = "From this environment's DB_PASSWORD secret."
  sensitive   = true
}

variable "app_secret" {
  type        = string
  description = "From this environment's APP_SECRET secret."
  sensitive   = true
}

variable "cat_greeting" {
  type        = string
  description = "From this environment's CAT_GREETING variable."
}

variable "registry_username" {
  type        = string
  description = "Who pulls from GHCR: the workflow's actor."
}

variable "registry_password" {
  type        = string
  description = "This run's GITHUB_TOKEN, to pull from GHCR."
  sensitive   = true
}
