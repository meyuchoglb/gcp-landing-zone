variable "bucket" {
  description = "Bucket para el state"
  type        = string
}

variable "prefix" {
  description = "Prefix del Bucket para el state"
  type        = string
}

variable "project_id" {
  description = "Project ID"
  type        = string
}

variable "default_region" {
  description = "Region por defecto"
  type        = string
}

variable "vpc_name" {
  description = "Nombre para VPC"
  type        = string
}

variable "subnet_name" {
  description = "Nombre de la subred"
  type        = string
}

variable "ip_range" {
  description = "CIDR para subnet de nodos"
  type        = string
}

variable "secondary_ip_ranges" {
  description = "Lista de rangos de IP secundarios para la subred"
  type = list(object({
    range_name    = string
    ip_cidr_range = string
  }))  
}