# The four names below (docker_host, port, bind_ip, and the output url) are
# fixed by the lab. The workflow sets them as TF_VAR_* environment variables.

variable "docker_host" {
  type        = string
  description = "Docker endpoint. In CI the workflow sets TF_VAR_docker_host to an ssh:// URL."
  # No default on purpose: a default that works on my laptop breaks in CI.
}

variable "port" {
  type        = number
  description = "Host port the proxy publishes on. Given by the workflow (TF_VAR_port)."
}

variable "bind_ip" {
  type        = string
  description = "Address the proxy binds to. Loopback on the course server; Caddy faces the internet."
  default     = "127.0.0.1"
}

variable "public_url" {
  type        = string
  description = "Public URL of the place. Set by the workflow (TF_VAR_public_url)."
  default     = ""
}

variable "name" {
  type        = string
  description = "Prefix for every resource name."
  default     = "catshop"
}

variable "replicas" {
  type        = number
  description = "How many web copies sit behind the proxy."
  default     = 2

  validation {
    condition     = var.replicas >= 2
    error_message = "One copy is nothing to balance: replicas must be at least 2."
  }
}
