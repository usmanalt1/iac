terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
      version = "~> 2.0"
    }
  }
}


provider "snowflake" {
  alias             = "sysadmin"
  organization_name = var.organization_name
  account_name      = var.account_name
  user              = var.user
  role              = "SYSADMIN"
  authenticator     = var.authenticator
  private_key       = var.snowflake_private_key
  preview_features_enabled = [
    "snowflake_stage_external_gcs_resource",
    "snowflake_file_format_resource"
  ]
}

provider "snowflake" {
  alias             = "useradmin"
  organization_name = var.organization_name
  account_name      = var.account_name
  user              = var.user
  role              = "SECURITYADMIN"
  authenticator     = var.authenticator
  private_key       = var.snowflake_private_key
}

provider "snowflake" {
  alias             = "accountadmin"
  organization_name = var.organization_name
  account_name      = var.account_name
  user              = var.user
  role              = "ACCOUNTADMIN"
  authenticator     = var.authenticator
  private_key       = var.snowflake_private_key
  preview_features_enabled = [
    "snowflake_storage_integration_gcs_resource",
    "snowflake_stage_external_gcs_resource",
  ]
}

module "snowflake_bootstrap" {
  source = "../../modules/snowflake_bootstrap"

  user_name      = var.user
  rsa_public_key = var.terraform_svc_public_key

  providers = {
    snowflake = snowflake.accountadmin
  }
}

module "snowflake_db" {
  source = "../../modules/snowflake"

  database_name  = var.database_name
  warehouse_name = var.warehouse_name
  warehouse_type = var.warehouse_type
  warehouse_size = var.warehouse_size
  schema_name    = var.schema_name

  providers = {
    snowflake = snowflake.sysadmin
  }
}

module "snowflake_roles" {
  source = "../../modules/snowlake_roles"

  role_name      = "NBA_APP_ROLE"
  database_name  = module.snowflake_db.database
  schema_name    = var.schema_name
  warehouse_name = module.snowflake_db.warehouse
  parent_role_name = "SYSADMIN"

  providers = {
    snowflake = snowflake.useradmin
  }

  depends_on = [module.snowflake_db]
}

module "snowflake_users" {
  source = "../../modules/snowflake_users"

  user_name         = "NBA_APP_USER"
  login_name        = "nba_app_user"
  display_name      = "NBA App User"
  email             = "6usmana@gmail.com"
  password          = var.nba_app_user_password
  role_name         = module.snowflake_roles.role_name
  default_warehouse = module.snowflake_db.warehouse

  providers = {
    snowflake = snowflake.useradmin
  }

  depends_on = [module.snowflake_roles]
}

module "snowflake_storage_integration" {
  source = "../../modules/snowflake_storage_integration"

  integration_name          = "NBA_GCS_INTEGRATION"
  enabled                   = true
  storage_allowed_locations = ["gcs://nba_season_data_dev/"]
  account_role_name         = module.snowflake_roles.role_name

  providers = {
    snowflake = snowflake.accountadmin
  }

  depends_on = [module.snowflake_db, module.snowflake_roles]
}

module "snowflake_stage" {
  source = "../../modules/snowflake_stage"

  file_format_name         = "NBA_PARQUET"
  file_format_type         = "PARQUET"
  database_name            = var.database_name
  schema_name              = var.schema_name
  stage_url                = "gcs://nba_season_data_dev/"
  account_role_name        = module.snowflake_roles.role_name
  storage_integration_name = module.snowflake_storage_integration.storage_integration_name

  providers = {
    snowflake = snowflake.sysadmin
  }

  depends_on = [module.snowflake_db, module.snowflake_roles, module.snowflake_storage_integration]
}


