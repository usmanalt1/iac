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
    private_key       = file(var.private_key_path)
}

module "snowflake" {
  source = "../../modules/snowflake"

  warehouse_name = var.warehouse_name
  warehouse_type = var.warehouse_type
  warehouse_size = var.warehouse_size
  database_name  = var.database_name
}
