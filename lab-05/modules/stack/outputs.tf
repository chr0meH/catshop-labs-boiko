output "copies" {
  description = "Names in this environment's proxy pool."
  value       = docker_container.app[*].name
}

output "digest" {
  description = "The digest this environment runs."
  value       = local.digest
}
