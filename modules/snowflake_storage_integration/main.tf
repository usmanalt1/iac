terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
    }
  }
}

resource "snowflake_storage_integration" "gcs" {
  name                      = var.integration_name
  type                      = "EXTERNAL_STAGE"
  storage_provider          = var.storage_provider
  enabled                   = var.enabled
  storage_allowed_locations = var.storage_allowed_locations
}




