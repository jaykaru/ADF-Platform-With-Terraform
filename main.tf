
data "azurerm_client_config" "current" {}
locals {
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Project     = "ADF-Platform-Demo"
  }
}
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

module "storage" {
  source                        = "./modules/storage"
  name                          = var.storage_account_name
  resource_group_name           = azurerm_resource_group.main.name
  location                      = azurerm_resource_group.main.location
  public_network_access_enabled = var.storage_public_network_access_enabled

  account_replication_type   = var.account_replication_type
  soft_delete_retention_days = var.soft_delete_retention_days
  container_names            = var.container_names

  tags = local.common_tags
}

module "adf_identity" {
  source              = "./modules/managed-identity"
  name                = "id-adf-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  tags                = local.common_tags
}

module "data_factory" {
  source              = "./modules/data-factory"
  data_factory_name   = "adf-${var.project_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  user_assigned_identity_id = module.adf_identity.id
  integration_runtime_name  = "ir-adf-managed-${var.environment}"
  tags                      = local.common_tags
}

# moved {
#   from = azurerm_key_vault.main
#   to   = module.key_vault.azurerm_key_vault.this
# }

module "key_vault" {
  source                        = "./modules/key-vault"
  name                          = var.key_vault_name
  location                      = azurerm_resource_group.main.location
  resource_group_name           = azurerm_resource_group.main.name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days    = var.key_vault_soft_delete_retention_days
  purge_protection_enabled      = var.key_vault_purge_protection_enabled
  public_network_access_enabled = var.key_vault_public_network_access_enabled
  tags                          = local.common_tags
}


// Assign the managed identity the "Storage Blob Data Contributor" role on the storage account
resource "azurerm_role_assignment" "adf_storage" {
  scope                = module.storage.id                # where the role assignment applies, in this case the storage account
  role_definition_name = "Storage Blob Data Contributor"  # what role is being assigned
  principal_id         = module.adf_identity.principal_id # who is being assigned the role, identity

  #don't perform the extra Entra service-principal lookup when creating the RBAC assignment, which can help when the UAMI has just been created in the same Terraform deployment.
  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "adf_keyvault" {
  scope                = module.key_vault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = module.adf_identity.principal_id

  skip_service_principal_aad_check = true
}

// Create a managed private endpoint for the storage account in the Data Factory's managed virtual network
resource "azurerm_data_factory_managed_private_endpoint" "storage" {
  name               = "mpe-adf-storage"
  data_factory_id    = module.data_factory.id
  target_resource_id = module.storage.id

  #Create private connectivity from the ADF Managed VNet to this Storage Account's Data Lake/DFS endpoint.
  subresource_name = "dfs"
}

resource "azurerm_data_factory_managed_private_endpoint" "key_vault" {
  name               = "mpe-adf-keyvault"
  data_factory_id    = module.data_factory.id
  target_resource_id = module.key_vault.id

  subresource_name = "vault"
}



# To view or create secret in key vault in portal you need to assign the "Key Vault Secrets Officer" role to the appropriate users or service principals.
resource "azurerm_role_assignment" "keyvault_secrets_officer" {
  for_each = toset(var.key_vault_admin_object_ids)

  scope                = module.key_vault.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = each.value
}

