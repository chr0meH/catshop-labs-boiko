variable "env" {
  type        = string
  description = "integration or prod. Prefixes every name in this environment."
}

variable "image" {
  type        = string
  description = "The application image, pinned by digest: ghcr.io/owner/repo@sha256:..."

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "Pin the image by digest (@sha256:...). A tag is a pointer somebody can move, and then prod is not what integration ran."
  }
}

variable "replicas" {
  type        = number
  description = "How many copies of the application sit behind the proxy."
  default     = 2

  validation {
    condition     = var.replicas >= 2
    error_message = "At least 2 copies: one copy is nothing to balance."
  }
}

variable "edge_network" {
  type        = string
  description = "The shared network created by ../../edge."
}

variable "db_password" {
  type        = string
  description = "This environment's DB_PASSWORD secret."
  sensitive   = true
}

variable "app_secret" {
  type        = string
  description = "This environment's APP_SECRET secret."
  sensitive   = true
}

variable "cat_greeting" {
  type        = string
  description = "This environment's CAT_GREETING variable."
}

variable "log_level" {
  type        = string
  description = "Differs per environment on purpose."
  default     = "info"
}

variable "cats_per_page" {
  type        = number
  description = "Differs per environment on purpose."
  default     = 3
}
