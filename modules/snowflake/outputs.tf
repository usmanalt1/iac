output "warehouse" {
  value = snowflake_warehouse.tf_warehouse.name
}

output "database" {
  value = snowflake_database.tf_db.name
}