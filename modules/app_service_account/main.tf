resource "google_service_account" "app" {
  account_id   = "${var.service_account_name}-${var.env}"
  display_name = "nba app service account (${var.env})"
  project      = var.project_id
}

resource "google_storage_bucket_iam_member" "app_object_admin" {
  bucket = var.bucket_name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.app.email}"
}
