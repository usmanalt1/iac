terraform {
  required_providers {
    snowflake = {
      source = "snowflakedb/snowflake"
    }
  }
}

resource "snowflake_database" "tf_db" {
  name         = var.database_name
  comment      = "Database for Terraform demo"
  is_transient = false
}

resource "snowflake_schema" "tf_schema" {
  name     = var.schema_name
  database = snowflake_database.tf_db.name
}

resource "snowflake_warehouse" "tf_warehouse" {
  name                      = var.warehouse_name
  warehouse_type            = var.warehouse_type
  warehouse_size            = var.warehouse_size
  max_cluster_count         = var.max_cluster_count
  min_cluster_count         = var.min_cluster_count
  auto_suspend              = var.auto_suspend
  auto_resume               = var.auto_resume
  enable_query_acceleration = var.enable_query_acceleration
  initially_suspended       = var.initially_suspended
}