variable "organization_name" {
  type = string
  default="kktqrvj"
}

variable "account_name" {
  type = string
  default="nn41846"
}

variable "snowflake_private_key" {
  type        = string
  sensitive   = true
  description = "Private key path for Snowflake authentication"
}

variable "terraform_svc_public_key" {
  type        = string
  sensitive   = true
  description = "RSA public key (PEM, without header/footer) for the TERRAFORM_SVC service account"
}

variable "user" {
  type = string
  default="TERRAFORM_SVC"
}

variable "authenticator" {
  type    = string
  default = "SNOWFLAKE_JWT"
}

variable "database_name" {
  type        = string
  description = "Name of the Snowflake database to create"
  default     = "NBA_APP_DB"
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

variable "schema_name" {
  type        = string
  description = "Name of the Snowflake schema to create"
  default     = "NBA"
}

variable "nba_app_user_password" {
  type        = string
  sensitive   = true
  default     = "ChangeMe123!" # Replace with a secure password or set via environment variable
  description = "Initial password for NBA_APP_USER. User will be forced to change on first login"
}

