# Add Data Factory module outputs here.
output "id" {
  value = azurerm_data_factory.this.id
}

output "name" {
  value = azurerm_data_factory.this.name
}

output "credential_name" {
  description = "Name of the ADF User Assigned Managed Identity credential."
  value       = azurerm_data_factory_credential_user_managed_identity.this.name
}