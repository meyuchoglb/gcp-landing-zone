resource "google_compute_subnetwork" "subnet" {
  name                  = var.subnet_name
  network               = var.vpc_self_link
  ip_cidr_range         = var.ip_cidr_range
  region                = var.region
  project               = var.project_id
  private_ip_google_access = var.private_ip_google_access
  purpose = var.purpose
  role = var.purpose == "REGIONAL_MANAGED_PROXY" ? var.role : null
  dynamic "secondary_ip_range" {
    for_each = var.secondary_ip_range
    content {
      range_name    = secondary_ip_range.value.range_name
      ip_cidr_range = secondary_ip_range.value.ip_cidr_range
    }
  }
}