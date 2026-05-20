variable "project_id" {
  description = "GCP project ID where network resources will be created."
  type        = string
}

variable "region" {
  description = "Default GCP region."
  type        = string
}

variable "environment" {
  description = "Environment name used in resource names."
  type        = string
}

variable "network_name" {
  description = "Base network name."
  type        = string
}

variable "subnets" {
  description = "Subnet definitions to create in the VPC."
  type = list(object({
    name          = string
    ip_cidr_range = string
    region        = string
  }))
}

