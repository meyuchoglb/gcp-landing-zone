variable "project_id" {
  description = "Proyecto."
  type        = string
}

variable "network" {
  description = "El nombre o URL del recurso de red en el que se creará la ruta."
  type        = string
}

variable "routes" {
  description = "Lista de rutas a crear. Cada ruta es un mapa con los atributos necesarios."
  type = list(object({
    name                = string
    dest_range          = string
    next_hop_vpn_tunnel = string
    priority            = optional(number, 1000)
    description         = optional(string, "")
  }))
}