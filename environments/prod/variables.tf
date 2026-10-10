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