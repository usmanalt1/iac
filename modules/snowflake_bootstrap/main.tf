terraform {
  required_providers {
    snowflake = {
      source = "snowflakedb/snowflake"
    }
  }
}

resource "snowflake_user" "terraform_svc" {
  name            = var.user_name
  login_name      = lower(var.user_name)
  display_name    = "Terraform Service Account"
  user_type       = "SERVICE"
  rsa_public_key  = var.rsa_public_key
  comment         = "Managed by Terraform. Used by all Terraform runs."
}

resource "snowflake_grant_account_role" "accountadmin" {
  role_name = "ACCOUNTADMIN"
  user_name = snowflake_user.terraform_svc.name
}
