output "network_name" {
  description = "Name of the created VPC network."
  value       = module.network.network_name
}

output "network_self_link" {
  description = "Self link of the created VPC network."
  value       = module.network.network_self_link
}

output "subnet_names" {
  description = "Names of the created subnetworks."
  value       = module.network.subnet_names
}

