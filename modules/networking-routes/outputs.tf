output "route_names" {
  description = "Los nombres de las rutas creadas."
  value       = [for route in google_compute_route.static_routes : route.name]
}