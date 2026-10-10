variable "project_id" {
  type        = string
  description = "GCP project ID where the service account will be created"
}

variable "env" {
  type = string
}

variable "service_account_name" {
  type    = string
  default = "nba-app-prod"
}

variable "bucket_name" {
  type        = string
  description = "Name of the GCS bucket to grant access to"
}
