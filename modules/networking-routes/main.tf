resource "google_compute_route" "static_routes" {
  project      = var.project_id
  count        = length(var.routes)
  name         = var.routes[count.index].name
  network      = var.network
  dest_range   = var.routes[count.index].dest_range
  next_hop_vpn_tunnel = var.routes[count.index].next_hop_vpn_tunnel
  priority     = var.routes[count.index].priority
  description  = var.routes[count.index].description
}