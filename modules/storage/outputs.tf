# Add storage module outputs here.
output "id" {
  description = "Resource ID of the ADLS Gen2 Storage Account."
  value       = azurerm_storage_account.this.id
}

output "name" {
  description = "Name of the ADLS Gen2 Storage Account."
  value       = azurerm_storage_account.this.name
}
# output "primary_dfs_endpoint" {
#   description = "Primary DFS endpoint of the ADLS Gen2 Storage Account."
#   value       = azurerm_storage_account.this.primary_dfs_endpoint
# }

# output "primary_blob_endpoint" {
#   description = "Primary Blob endpoint of the ADLS Gen2 Storage Account."
#   value       = azurerm_storage_account.this.primary_blob_endpoint
# }