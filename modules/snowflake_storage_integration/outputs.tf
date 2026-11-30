output "storage_integration_name" {
  value = snowflake_storage_integration_gcs.gcs.name
}

output "storage_gcs_service_account" {
  value = snowflake_storage_integration_gcs.gcs.describe_output[0].service_account
}