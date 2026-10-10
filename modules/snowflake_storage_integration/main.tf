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

resource "snowflake_grant_privileges_to_account_role" "integration_usage" {
  account_role_name = var.account_role_name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "INTEGRATION"
    object_name = snowflake_storage_integration_gcs.gcs.name
  }
}




