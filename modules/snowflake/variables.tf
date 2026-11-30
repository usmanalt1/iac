variable "warehouse_name" {
  type        = string
  description = "Name of the Snowflake warehouse to create"
}

variable "warehouse_type" {
  type        = string
  description = "Type of the Snowflake warehouse (e.g., 'STANDARD', 'XSMALL', 'SMALL', 'MEDIUM', 'LARGE', 'X-LARGE')"
}

variable "warehouse_size" {
  type        = string
  description = "Size of the Snowflake warehouse (e.g., 'XSMALL', 'SMALL', 'MEDIUM', 'LARGE', 'X-LARGE')"
}

variable "database_name" {
  type        = string
  description = "Name of the Snowflake database to create"
}

variable "max_cluster_count" {
  type        = number
  description = "Maximum number of clusters for the warehouse (for multi-cluster warehouses)"
  default     = 1
}

variable "min_cluster_count" {
  type        = number
  description = "Minimum number of clusters for the warehouse (for multi-cluster warehouses)"
  default     = 1
}

variable "auto_suspend" {
  type        = number
  description = "Time in seconds before the warehouse is automatically suspended when not in use"
  default     = 300
}

variable "auto_resume" {
  type        = bool
  description = "Whether the warehouse should automatically resume when a query is executed"
  default     = true
}

variable "enable_query_acceleration" {
  type        = bool
  description = "Whether to enable query acceleration for the warehouse"
  default     = false
}

variable "initially_suspended" {
  type        = bool
  description = "Whether the warehouse should be initially suspended after creation"
  default     = true
}

variable schema_name {
  type        = string
  description = "Name of the Snowflake schema to create"
}
