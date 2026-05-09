terraform {
  required_providers {
    snowflake = {
      source = "snowflakedb/snowflake"
    }
  }
}

provider "snowflake" {
    organization_name = var.organization_name
    account_name      = var.account_name
    user              = var.user
    role              = var.role
    authenticator     = var.authenticator
    private_key       = var.snowflake_private_key
}

module "snowflake" {
  source = "../../modules/snowflake"

  database_name  = var.database_name
  warehouse_name = var.warehouse_name
  warehouse_type = var.warehouse_type
  warehouse_size = var.warehouse_size
}

module "snowflake_db" {
  source = "../../modules/snowflake"

  database_name  = var.database_name
  warehouse_name = var.warehouse_name
  warehouse_type = var.warehouse_type
  warehouse_size = var.warehouse_size
}
