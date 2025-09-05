variable "vpc_name" {
  description = "The name of the VPC network"
  type        = string
}

variable "project_id" {
  description = "The ID of the project in which to create the VPC"
  type        = string
}

variable "auto_create_subnetworks" {
  description = "When set to true, the VPC is created in 'auto' mode"
  type        = bool
  default     = false
}