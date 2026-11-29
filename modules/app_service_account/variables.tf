variable "project_id" {
  type        = string
  description = "GCP project ID where the service account will be created"
}

variable "env" {
  type = string
}

variable "service_account_name" {
  type    = string
  default = "nba-app"
}

variable "bucket_names" {
  type        = list(string)
  description = "Names of the GCS buckets to grant object admin access to"
}
