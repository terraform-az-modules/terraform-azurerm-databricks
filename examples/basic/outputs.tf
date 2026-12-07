output "databricks_workspace_id" {
  value       = module.databricks.databricks_workspace_id
  description = "ID of the Databricks workspace."
}

output "databricks_workspace_url" {
  value       = module.databricks.databricks_workspace_url
  description = "URL of the Databricks workspace."
}
