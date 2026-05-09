terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
      version = "~> 1.0"
    }
  }
}

resource "snowflake_account_role" "role" {
  name    = var.role_name
  comment = "Role with query permissions on tables in schema ${var.schema_name} of database ${var.database_name}"
}

resource "snowflake_grant_privileges_to_account_role" "warehouse_usage" {
  count             = var.warehouse_name != null ? 1 : 0
  account_role_name = snowflake_account_role.role.name
  privileges        = var.warehouse_privileges

  on_account_object {
    object_type = "WAREHOUSE"
    object_name = var.warehouse_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "database_usage" {
  account_role_name = snowflake_account_role.role.name
  privileges        = var.database_privileges

  on_account_object {
    object_type = "DATABASE"
    object_name = var.database_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "schema_usage" {
  account_role_name = snowflake_account_role.role.name
  privileges        = var.schema_privileges

  on_schema {
    schema_name = "\"${var.database_name}\".\"${var.schema_name}\""
  }
}

resource "snowflake_grant_privileges_to_account_role" "table_privileges" {
  account_role_name = snowflake_account_role.role.name
  privileges        = var.table_privileges

  on_schema_object {
    all {
      object_type_plural = "TABLES"
      in_schema          = "\"${var.database_name}\".\"${var.schema_name}\""
    }
  }
}

resource "snowflake_grant_privileges_to_account_role" "future_table_privileges" {
  account_role_name = snowflake_account_role.role.name
  privileges        = var.table_privileges

  on_schema_object {
    future {
      object_type_plural = "TABLES"
      in_schema          = "\"${var.database_name}\".\"${var.schema_name}\""
    }
  }
}

resource "snowflake_grant_account_role" "role_to_parent" {
  count            = var.parent_role_name != null ? 1 : 0
  role_name        = snowflake_account_role.role.name
  parent_role_name = var.parent_role_name
}
