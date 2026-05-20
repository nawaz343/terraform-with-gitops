variable "project_id" {
  description = "GCP project ID where resources will be managed."
  type        = string
}

variable "region" {
  description = "Default GCP region."
  type        = string
  default     = "us-central1"
}

variable "environment" {
  description = "Environment name, such as dev, stage, or prod."
  type        = string
  default     = "dev"
}

variable "network_name" {
  description = "Base name for the VPC network."
  type        = string
  default     = "shared"
}

variable "subnets" {
  description = "Subnet definitions for the VPC."
  type = list(object({
    name          = string
    ip_cidr_range = string
    region        = string
  }))
  default = [
    {
      name          = "primary"
      ip_cidr_range = "10.10.0.0/20"
      region        = "us-central1"
    }
  ]
}
