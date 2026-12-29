output "url" {
  value = google_cloud_run_v2_service.service.uri
}

output "secret_ids" {
  value       = { for name, secret in google_secret_manager_secret.env : name => secret.secret_id }
  description = "Environment variable name to secret ID, for jobs that share this service's secrets"
}
