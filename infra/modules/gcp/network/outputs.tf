output "network_name" {
  description = "Name of the VPC network."
  value       = google_compute_network.this.name
}

output "network_self_link" {
  description = "Self link of the VPC network."
  value       = google_compute_network.this.self_link
}

output "subnet_names" {
  description = "Names of the subnetworks."
  value       = [for subnet in google_compute_subnetwork.this : subnet.name]
}

