output "vpc_self_link" {
  description = "The self-link of the VPC"
  value       = google_compute_network.vpc.self_link
}

output "id" {
  description = "The self-link of the VPC"
  value       = google_compute_network.vpc.id
}