terraform {
  required_version = ">= 1.6.0"

  backend "gcs" {}

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.45"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "network" {
  source = "../../../modules/gcp/network"

  project_id   = var.project_id
  region       = var.region
  environment  = var.environment
  network_name = var.network_name
  subnets      = var.subnets
}

