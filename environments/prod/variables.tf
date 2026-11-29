variable "project_id" {
  type = string
  default="nba-ua-prod"
}

variable "env" {
  type    = string
  default = "prod"
}

variable "region" {
  type    = string
  default = "europe-west2"
}

variable "bucket_name" {
  type        = string
  default     = "nba-ua-prod-bucket"
  description = "Name of the GCS bucket to create"
}

variable "injury_report_bucket_name" {
  type        = string
  default     = "nba-ua-prod-injury-report"
  description = "Name of the GCS bucket for injury reports"
}