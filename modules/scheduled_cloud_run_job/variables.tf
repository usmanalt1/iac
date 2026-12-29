variable "project_id" {
  type        = string
  description = "GCP project ID where the job runs"
}

variable "region" {
  type = string
}

variable "name" {
  type        = string
  description = "Cloud Run job name; also prefixes its secrets and scheduler trigger"
}

variable "image" {
  type        = string
  description = "Initial container image; later images are deployed by the app's CI"
}

variable "command" {
  type        = list(string)
  description = "Command to run in place of the image's own"
}

variable "service_account_email" {
  type        = string
  description = "Service account the job runs as, and the scheduler starts it as"
}

variable "schedule" {
  type        = string
  description = "Cron schedule. A run can overlap the last one, so the command must handle that"
}

variable "time_zone" {
  type    = string
  default = "Europe/London"
}

variable "timeout_seconds" {
  type        = number
  description = "Longest one run may take"
}

variable "max_retries" {
  type    = number
  default = 1
}

variable "cpu" {
  type    = string
  default = "1"
}

variable "memory" {
  type    = string
  default = "1Gi"
}

variable "env_vars" {
  type        = map(string)
  default     = {}
  description = "Plain environment variables; never put secrets here"
}

variable "secret_env_vars" {
  type        = list(string)
  default     = []
  description = "Environment variable names to create new secrets for"
}

variable "shared_secret_ids" {
  type        = map(string)
  default     = {}
  description = "Environment variable name to existing secret ID. The service account must already have access"
}
