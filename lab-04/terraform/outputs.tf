output "url" {
  description = "Where the place answers. Every probe reads this."
  value       = var.public_url != "" ? trimsuffix(var.public_url, "/") : "http://${var.bind_ip}:${var.port}"
}

output "backends" {
  description = "Names in the proxy's pool. Change replicas and watch this change."
  value       = docker_container.web[*].name
}

output "proxy_conf" {
  description = "The rendered nginx config of the proxy, for the PR answer."
  value       = local.proxy_conf
}
