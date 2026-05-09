variable "role_name" {
  type        = string
  nullable    = false
  description = "Name of the Snowflake role to create"
}

variable "parent_role_name" {
  type        = string
  default     = null
  description = "Name of the parent role to grant the new role to (optional)"
}

variable "database_name" {
  type        = string
  nullable    = false
  description = "Name of the Snowflake database to grant access to"
}

variable "schema_name" {
  type        = string
  nullable    = false
  description = "Name of the Snowflake schema to grant access to"
}

variable "warehouse_name" {
  type        = string
  default     = null
  description = "Name of the Snowflake warehouse to grant access to (optional)"
}

variable "warehouse_privileges" {
  type        = list(string)
  default     = ["USAGE"]
  description = "List of privileges to grant on the warehouse"
}

variable "database_privileges" {
  type        = list(string)
  default     = ["USAGE"]
  description = "List of privileges to grant on the database"
}

variable "schema_privileges" {
  type        = list(string)
  default     = ["USAGE"]
  description = "List of privileges to grant on the schema"
}

variable "table_privileges" {
  type        = list(string)
  default     = ["SELECT"]
  description = "List of privileges to grant on all tables in the schema"
}
