output "storage_integration_name" {
  value = snowflake_storage_integration.gcs.name
}

output "storage_gcs_service_account" {
  value = snowflake_storage_integration.gcs.storage_gcs_service_account
}