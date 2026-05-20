resource "google_compute_network" "this" {
  project                 = var.project_id
  name                    = "${var.environment}-${var.network_name}-vpc"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "this" {
  for_each = { for subnet in var.subnets : subnet.name => subnet }

  project       = var.project_id
  name          = "${var.environment}-${each.value.name}"
  ip_cidr_range = each.value.ip_cidr_range
  region        = each.value.region
  network       = google_compute_network.this.id
}

