terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
    }
  }
}

resource "snowflake_user" "user" {
  name                 = var.user_name
  login_name           = var.login_name
  display_name         = var.display_name
  email                = var.email
  password             = var.password
  comment              = var.comment
  disabled             = var.disabled
  must_change_password = var.must_change_password
  default_role         = var.role_name
  default_warehouse    = var.default_warehouse
}

resource "snowflake_grant_account_role" "grant_role" {
  count     = var.role_name != null ? 1 : 0
  role_name = var.role_name
  user_name = snowflake_user.user.name
}
