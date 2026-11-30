output "job_name" {
  value = google_cloud_scheduler_job.trigger.name
}

output "github_pat_secret_id" {
  value = google_secret_manager_secret.github_pat.secret_id
}
