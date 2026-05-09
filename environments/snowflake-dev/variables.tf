variable "organization_name" {
  type = string
  default="kktqrvj"
}

variable "account_name" {
  type = string
  default="nn41846"
}

variable "private_key_path" {
  type        = string
  description = "Private key path for Snowflake authentication"
  default     = "~/.ssh/snowflake_tf_snow_key.p8"
}

variable "user" {
  type = string
  default="TERRAFORM_SVC"
}

variable "role" {
  type = string
  default="SYSADMIN"
}

variable "authenticator" {
  type    = string
  default = "SNOWFLAKE_JWT"
}

variable "warehouse_name" {
  type        = string
  description = "Name of the Snowflake warehouse to create"
  default     = "NBA_APP_WH"
}

variable "warehouse_type" {
  type        = string
  description = "Type of the Snowflake warehouse (e.g., 'STANDARD', 'XSMALL', 'SMALL', 'MEDIUM', 'LARGE', 'X-LARGE')"
  default     = "STANDARD"
}

variable "warehouse_size" {
  type        = string
  description = "Size of the Snowflake warehouse (e.g., 'XSMALL', 'SMALL', 'MEDIUM', 'LARGE', 'X-LARGE')"
  default     = "XSMALL"
}