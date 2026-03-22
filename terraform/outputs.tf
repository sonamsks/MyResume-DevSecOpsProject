output "cluster_name" {
  value = google_container_cluster.gke_cluster.name
}

output "cluster_endpoint" {
  value = google_container_cluster.gke_cluster.endpoint
}

output "kube_config" {
  value = google_container_cluster.gke_cluster.master_auth.0.cluster_ca_certificate
}
