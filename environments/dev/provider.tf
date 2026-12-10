# HOW to connect: which provider to use and how to log in to Genesys Cloud.
terraform {
  required_providers {
    genesyscloud = {
      source = "mypurecloud/genesyscloud"
    }
  }
}

variable "oauth_client_id" {
  type = string
}

variable "oauth_client_secret" {
  type      = string
  sensitive = true
}

variable "region" {
  type    = string
  default = "us-west-2"
}

provider "genesyscloud" {
  oauthclient_id     = var.oauth_client_id
  oauthclient_secret = var.oauth_client_secret
  aws_region         = var.region
}
