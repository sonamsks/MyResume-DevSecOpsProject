terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.5"
    }
  }
  required_version = ">= 1.4.0"
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

resource "google_compute_network" "vpc_network" {
  name                    = "myresume-vpc"
  auto_create_subnetworks = true
}

resource "google_container_cluster" "gke_cluster" {
  name     = "myresume-gke-cluster"
  location = var.zone

  remove_default_node_pool = true

  network    = google_compute_network.vpc_network.name
}

resource "google_container_node_pool" "primary_nodes" {
  name       = "myresume-node-pool"
  location   = google_container_cluster.gke_cluster.location
  cluster    = google_container_cluster.gke_cluster.name
  node_count = 2

  node_config {
    machine_type = "e2-medium"
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }
}
