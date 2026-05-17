variable "file_format_name" {
  type        = string
  default     = "NBA_FILE_FORMAT"
  description = "Name of the Snowflake file format to create"
}

variable "file_format_type" {
  type        = string
  default     = "CSV"
  description = "Type of the Snowflake file format (e.g., 'CSV', 'JSON', 'AVRO', 'ORC', 'PARQUET')"
}

variable "database_name" {
  type        = string
  description = "Name of the Snowflake database where the file format will be created"
}

variable "schema_name" {
  type        = string
  description = "Name of the Snowflake schema where the file format will be created"
}

variable "stage_url" {
  type        = string
  description = "URL for the Snowflake stage (e.g., 's3://my-bucket/path/' or 'gcs://my-bucket/path/')"
}

variable "account_role_name" {
  type        = string
  description = "Name of the Snowflake role to grant file format and stage usage to"
}

variable "storage_integration_name" {
  type        = string
  description = "Name of the Snowflake storage integration to use for the stage"
}
