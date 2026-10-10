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