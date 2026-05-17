terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
    }
  }
}

resource "snowflake_file_format" "file_format" {
  name        = var.file_format_name
  database    = var.database_name
  schema      = var.schema_name
  format_type = var.file_format_type
}

resource "snowflake_stage_external_gcs" "stage" {
  name        = "${var.file_format_name}_STAGE"
  database    = var.database_name
  schema      = var.schema_name
  url         = var.stage_url
  storage_integration = var.storage_integration_name
  file_format {
    format_name = "${var.database_name}.${var.schema_name}.${snowflake_file_format.file_format.name}"
  }
}

resource "snowflake_grant_privileges_to_account_role" "grant_file_format_usage" {
  account_role_name = var.account_role_name
  privileges        = ["USAGE"]

  on_schema_object {
    all {
      object_type_plural = "FILE FORMATS"
      in_schema          = "\"${var.database_name}\".\"${var.schema_name}\""
    }
  }

  depends_on = [snowflake_file_format.file_format]
}

resource "snowflake_grant_privileges_to_account_role" "grant_file_format_usage_future" {
  account_role_name = var.account_role_name
  privileges        = ["USAGE"]

  on_schema_object {
    future {
      object_type_plural = "FILE FORMATS"
      in_schema          = "\"${var.database_name}\".\"${var.schema_name}\""
    }
  }
}

resource "snowflake_grant_privileges_to_account_role" "grant_stage_usage" {
  account_role_name = var.account_role_name
  privileges        = ["USAGE", "READ"]

  on_schema_object {
    all {
      object_type_plural = "STAGES"
      in_schema          = "\"${var.database_name}\".\"${var.schema_name}\""
    }
  }

  depends_on = [snowflake_stage_external_gcs.stage]
}



