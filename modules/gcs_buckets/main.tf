resource "google_storage_bucket" "gcs_bucket" {
  name     = var.bucket_name
  location = var.bucket_region
  project = var.project_id
  force_destroy = true

  lifecycle_rule {
    action {
      type = "Delete"
    }

    condition {
      age = 10
    }
  }
}
