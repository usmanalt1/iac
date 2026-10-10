# Terraform creates the secret only. Add the GitHub PAT outside Terraform:
#   read -rs PAT; printf '%s' "$PAT" | gcloud secrets versions add <secret-id> --data-file=- --project=<project>
resource "google_secret_manager_secret" "github_pat" {
  project   = var.project_id
  secret_id = "${var.name}-github-pat"

  replication {
    auto {}
  }
}

# Cloud Scheduler can't read Secret Manager at runtime, so the PAT is resolved here
# and stored in the job's headers (and therefore in Terraform state).
data "google_secret_manager_secret_version" "github_pat" {
  project = var.project_id
  secret  = google_secret_manager_secret.github_pat.secret_id
}

resource "google_cloud_scheduler_job" "trigger" {
  name             = var.name
  project          = var.project_id
  region           = var.region
  schedule         = var.schedule
  time_zone        = var.time_zone
  attempt_deadline = "60s"

  retry_config {
    retry_count          = 3
    min_backoff_duration = "30s"
  }

  http_target {
    http_method = "POST"
    uri         = "https://api.github.com/repos/${var.github_repo}/actions/workflows/${var.workflow_file}/dispatches"
    body        = base64encode(jsonencode({ ref = var.git_ref }))

    headers = {
      "Accept"        = "application/vnd.github+json"
      "Content-Type"  = "application/json"
      "Authorization" = "Bearer ${data.google_secret_manager_secret_version.github_pat.secret_data}"
    }
  }
}
