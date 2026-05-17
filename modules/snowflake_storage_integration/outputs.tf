output "storage_integration_name" {
  value = snowflake_storage_integration_gcs.gcs.name
}

output "storage_gcs_service_account" {
  value = snowflake_storage_integration_gcs.gcs.storage_gcp_service_account
}