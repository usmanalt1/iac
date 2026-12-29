variable "bucket_name" {
  type        = string
  description = "Name of the GCS bucket to create"
}

variable "bucket_region" {
  type        = string
  description = "Region where the bucket will be created"
}

variable "project_id" {
  type        = string
  description = "GCP project ID where the bucket will be created"
}
variable "force_destroy" {
  type        = bool
  default     = true
  description = "Allow Terraform to delete the bucket even when it contains objects"
}

variable "delete_after_days" {
  type        = number
  default     = 10
  description = "Delete objects older than this many days; null keeps objects forever"
}
