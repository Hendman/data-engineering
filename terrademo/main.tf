terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
  }
}

provider "google" {
  credentials = "/workspaces/data-engineering/terrademo/my-creds.json"
  project     = "silver-fiber-447616-a3"
  region      = "us-central1"
}

resource "google_storage_bucket" "demo-bucket" {
  name          = "silver-fiber-447616-a3-bucket"
  location      = "US"
  force_destroy = true



  lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "AbortIncompleteMultipartUpload"
    }
  }
}
