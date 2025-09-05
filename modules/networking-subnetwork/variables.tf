variable "subnet_name" {
  description = "The name of the subnetwork"
  type        = string
}

variable "vpc_self_link" {
  description = "The self-link of the VPC where the subnetwork will be created"
  type        = string
}

variable "region" {
  description = "The region where the subnetwork will be created"
  type        = string
}

variable "ip_cidr_range" {
  description = "The IP CIDR range of the subnetwork"
  type        = string
}

variable "project_id" {
  description = "The ID of the project in which to create the subnetwork"
  type        = string
}

variable "private_ip_google_access" {
  description = "Whether to enable Google Private Access"
  type        = bool
  default     = false
}

variable "secondary_ip_range" {
  description = "Secondary IP ranges for the subnetwork"
  type        = list(object({
    range_name    = string
    ip_cidr_range = string
  }))
  default = []
}

variable "purpose" {
  description = "The purpose of the subnetwork"
  type        = string
  default     = "PRIVATE"
  validation {
    condition = contains(["PRIVATE", "REGIONAL_MANAGED_PROXY", "GLOBAL_MANAGED_PROXY", "PRIVATE_SERVICE_CONNECT"], var.purpose)
    error_message = "Purpose must be one of: PRIVATE, REGIONAL_MANAGED_PROXY, GLOBAL_MANAGED_PROXY, PRIVATE_SERVICE_CONNECT"
  }
}

variable "role" {
  description = "The role of the subnetwork if purpose is REGIONAL_MANAGED_PROXY"
  type        = string
  default     = null
}