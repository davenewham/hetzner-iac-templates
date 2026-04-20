terraform {
  required_version = "~> 1.11"
  required_providers {
    hcloud = {
      source  = "opentofu/hcloud"
      version = "1.60.1"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.8.1"
    }
    http = {
      source  = "opentofu/http"
      version = "3.5.0"
    }
  }
}

provider "hcloud" {
  token = var.hetzner_cloud_token
}