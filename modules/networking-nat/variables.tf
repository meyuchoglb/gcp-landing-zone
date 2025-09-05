variable "project_id" {
  description = "El ID del proyecto de GCP"
  type        = string
}

variable "region" {
  description = "La región donde se desplegará el Cloud NAT"
  type        = string
}

variable "router_name" {
  description = "El nombre del router existente"
  type        = string
}

variable "nat_ip_name" {
  description = "El nombre de la dirección IP estática"
  type        = string
}

variable "nat_name" {
  description = "El nombre del Cloud NAT"
  type        = string
}

variable "fixed_ip" {
  description = "Indica si se debe usar una IP fija"
  type        = bool
}