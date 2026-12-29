resource "google_storage_bucket" "gcs_bucket" {
  name          = var.bucket_name
  location      = var.bucket_region
  project       = var.project_id
  force_destroy = var.force_destroy

  dynamic "lifecycle_rule" {
    for_each = var.delete_after_days == null ? [] : [var.delete_after_days]
    content {
      action {
        type = "Delete"
      }

      condition {
        age = lifecycle_rule.value
      }
    }
  }
}
