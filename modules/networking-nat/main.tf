resource "google_compute_address" "nat_ip" {
  count   = var.fixed_ip ? 1 : 0
  project = var.project_id
  name    = var.nat_ip_name
  region  = var.region
}

resource "google_compute_router_nat" "cloud_nat" {
  project = var.project_id
  name    = var.nat_name
  router  = var.router_name
  region  = var.region

  nat_ip_allocate_option = var.fixed_ip ? "MANUAL_ONLY" : "AUTO_ONLY"
  nat_ips                = var.fixed_ip ? [google_compute_address.nat_ip[0].self_link] : []

  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}