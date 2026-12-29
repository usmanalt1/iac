variable "project_id" {
  type = string
  default="nba-ua-dev"
}

variable "env" {
  type    = string
  default = "dev"
}

variable "region" {
  type    = string
  default = "europe-west2"
}

variable "bucket_name" {
  type        = string
  default     = "nba-ua-dev-bucket"
  description = "Name of the GCS bucket to create"
}

variable "snowflake_gcs_service_account" {
  type        = string
  default     = "iyyczdtdcn@awseuwest2-1-e88b.iam.gserviceaccount.com"
}
