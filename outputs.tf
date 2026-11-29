output "key_vault_id" {
  description = "Resource ID of the environment's Key Vault."
  value       = module.key_vault.id
}

output "key_vault_uri" {
  description = "URI of the environment's Key Vault."
  value       = module.key_vault.vault_uri
}

output "resource_group_name" {
  description = "Name of the ADF platform Resource Group."
  value       = azurerm_resource_group.main.name
}

output "storage_account_id" {
  description = "Resource ID of the ADF data Storage Account."
  value       = module.storage.id
}

output "storage_account_name" {
  description = "Name of the ADF data Storage Account."
  value       = module.storage.name
}

output "data_factory_id" {
  description = "Resource ID of Azure Data Factory."
  value       = module.data_factory.id
}

output "data_factory_name" {
  description = "Name of Azure Data Factory."
  value       = module.data_factory.name
}

output "adf_identity_id" {
  description = "Resource ID of the ADF User Assigned Managed Identity."
  value       = module.adf_identity.id
}

output "adf_identity_client_id" {
  description = "Client ID of the ADF User Assigned Managed Identity."
  value       = module.adf_identity.client_id
}

output "adf_identity_principal_id" {
  description = "Principal ID of the ADF User Assigned Managed Identity."
  value       = module.adf_identity.principal_id
}

output "adf_credential_name" {
  description = "Name of the ADF User Assigned Managed Identity credential."
  value       = module.data_factory.credential_name
}

output "adf_integration_runtime_name" {
  description = "Name of the ADF Managed VNet Integration Runtime."
  value       = module.data_factory.integration_runtime_name
}

output "adf_integration_runtime_id" {
  description = "Resource ID of the ADF Managed VNet Integration Runtime."
  value       = module.data_factory.integration_runtime_id
}


