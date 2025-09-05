output "nat_ip_address" {
  description = "La dirección IP estática asignada al Cloud NAT, si se creó"
  value       = var.fixed_ip ? google_compute_address.nat_ip[0].address : null
}