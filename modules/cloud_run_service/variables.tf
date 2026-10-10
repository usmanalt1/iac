variable "project_id" {
  type        = string
  description = "GCP project ID where the service runs"
}

variable "region" {
  type = string
}

variable "name" {
  type        = string
  description = "Cloud Run service name"
}

variable "image" {
  type        = string
  description = "Initial container image; later images are deployed by the app's CI"
}

variable "service_account_email" {
  type        = string
  description = "Service account the service runs as"
}

variable "port" {
  type    = number
  default = 8080
}

variable "cpu" {
  type    = string
  default = "2"
}

variable "memory" {
  type    = string
  default = "2Gi"
}

variable "max_instances" {
  type    = number
  default = 10
}

variable "concurrency" {
  type    = number
  default = 160
}

variable "timeout_seconds" {
  type    = number
  default = 900
}

variable "allow_unauthenticated" {
  type    = bool
  default = true
}

variable "env_vars" {
  type        = map(string)
  default     = {}
  description = "Plain environment variables; never put secrets here"
}

variable "secret_env_vars" {
  type        = list(string)
  default     = []
  description = "Environment variable names read from Secret Manager"
}
