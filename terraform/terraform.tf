terraform {
  backend "gcs" {
    bucket = "devops-crashcourse-team6-tfstate"
    prefix = "infra"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.0"
    }

    namecheap = {
      source  = "namecheap/namecheap"
      version = "~> 2.0"
    }
  }
}
