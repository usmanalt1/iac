variable "integration_name" {
  type        = string
  description = "Name of the Snowflake storage integration"
}

variable "storage_provider" {
  type        = string
  description = "Cloud storage provider (e.g., 'GCS', 'S3', 'AZURE')"
}

variable "enabled" {
  type        = bool
  default     = true
  description = "Whether the storage integration is enabled"
}

variable "storage_allowed_locations" {
  type        = list(string)
  description = "List of allowed storage locations (e.g., ['gcs://my-bucket/'])"
}
