variable "docker_host" {
  type        = string
  description = "Docker endpoint, ssh:// on the course server."
}

variable "port" {
  type        = number
  description = "The one host port this space was given."
}

variable "bind_ip" {
  type        = string
  description = "Loopback on the course server; Caddy faces the internet."
  default     = "127.0.0.1"
}

variable "public_url" {
  type        = string
  description = "Public URL of the space, set by the workflow."
  default     = ""
}

variable "edge_network" {
  type        = string
  description = "Network the front door and every environment's proxy share."
  default     = "catshop-edge"
}

variable "envs" {
  type        = list(string)
  description = "Environments the front door routes to, by path."
  default     = ["integration", "prod"]
}
