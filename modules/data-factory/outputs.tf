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

output "integration_runtime_id" {
  description = "Resource ID of the Managed VNet Azure Integration Runtime."
  value       = azurerm_data_factory_integration_runtime_azure.managed_vnet.id
}

output "integration_runtime_name" {
  description = "Name of the Managed VNet Azure Integration Runtime."
  value       = azurerm_data_factory_integration_runtime_azure.managed_vnet.name
}