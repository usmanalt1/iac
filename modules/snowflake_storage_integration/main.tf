terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
    }
  }
}

resource "snowflake_storage_integration_gcs" "gcs" {
  name                      = var.integration_name
  enabled                   = var.enabled
  storage_allowed_locations = var.storage_allowed_locations
}




