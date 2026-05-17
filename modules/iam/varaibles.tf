variable "project_id" {
  type = string
}

variable "env" {
  type = string
}

variable "service_account_name" {
  type    = string
  default = "dbt-sa"
}

variable "bucket_name" {
  type        = string
  description = "Name of the GCS bucket to grant access to"
}

# variable "snowflake_gcs_service_account" {
#   type        = string
#   description = "Snowflake-managed GCS service account email from the storage integration"
# }
