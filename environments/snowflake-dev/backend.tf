# save state locally for now, will move to GCS once we have the project setup
terraform {
  backend "gcs" {
    bucket = "nba-dev-snowflake-tf-state"
    prefix = "snowflake-dev"
  }
}