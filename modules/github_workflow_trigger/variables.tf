variable "project_id" {
  type        = string
  description = "GCP project ID where the scheduler job runs"
}

variable "region" {
  type = string
}

variable "name" {
  type        = string
  description = "Scheduler job name; also prefixes the PAT secret"
}

variable "schedule" {
  type        = string
  description = "Cron schedule"
}

variable "time_zone" {
  type    = string
  default = "Europe/London"
}

variable "github_repo" {
  type        = string
  description = "owner/repo"
}

variable "workflow_file" {
  type        = string
  description = "Workflow file name in .github/workflows"
}

variable "git_ref" {
  type    = string
  default = "main"
}
