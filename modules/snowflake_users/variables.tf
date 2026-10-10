variable "user_name" {
  type        = string
  description = "Name of the Snowflake user to create"
}

variable "login_name" {
  type        = string
  description = "Login name for the Snowflake user"
}

variable "display_name" {
  type        = string
  description = "Display name for the Snowflake user"
}

variable "email" {
  type        = string
  description = "Email address for the Snowflake user"
}

variable "comment" {
  type        = string
  default     = ""
  description = "Comment for the Snowflake user"
}

variable "disabled" {
  type        = bool
  default     = false
  description = "Whether the Snowflake user is disabled"
}

variable "password" {
  type        = string
  sensitive   = true
  description = "Initial password for the user. Will be required to change on first login"
}

variable "must_change_password" {
  type        = bool
  default     = true
  description = "Whether the user must change their password on first login. Set to false for service accounts"
}

variable "role_name" {
  type        = string
  default     = null
  description = "Name of the role to grant to the user and set as their default role (optional)"
}

variable "default_warehouse" {
  type        = string
  default     = null
  description = "Name of the default warehouse for the user (optional)"
}
