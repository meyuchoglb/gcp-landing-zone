variable "project_id" {
  description = "El ID del proyecto de GCP"
  type        = string
}

variable "region" {
  description = "La región donde se desplegará el Cloud NAT"
  type        = string
}

variable "network" {
  description = "Link de la VPC"
  type        = string
}

variable "router_name" {
  description = "El nombre del router"
  type        = string
}