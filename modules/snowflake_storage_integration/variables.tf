variable "integration_name" {
  type        = string
  description = "Name of the Snowflake storage integration"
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

variable "account_role_name" {
  type        = string
  description = "Name of the account role to grant USAGE on the storage integration"
}
