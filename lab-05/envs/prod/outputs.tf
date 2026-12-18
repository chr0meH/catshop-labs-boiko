output "copies" {
  description = "The copies behind this environment's proxy."
  value       = module.stack.copies
}

output "digest" {
  description = "The digest this environment runs."
  value       = module.stack.digest
}
