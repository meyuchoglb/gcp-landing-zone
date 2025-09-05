output "subnet_self_link" {
  description = "The self-link of the subnetwork"
  value       = google_compute_subnetwork.subnet.self_link
}

output "secondary_ip_ranges" {
  description = "List of secondary IP ranges with their names and CIDR ranges"
  value = [
    for range in google_compute_subnetwork.subnet.secondary_ip_range : {
      range_name    = range.range_name
      ip_cidr_range = range.ip_cidr_range
    }
  ]
}

output "id" {
  description = "The self-link of the subnetwork"
  value       = google_compute_subnetwork.subnet.id
}