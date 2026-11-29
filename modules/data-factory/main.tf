# Add Azure Data Factory resources here.
resource "azurerm_data_factory" "this" {
  name                = var.data_factory_name
  location            = var.location
  resource_group_name = var.resource_group_name

  managed_virtual_network_enabled = true


  identity {
    type = "UserAssigned"

    identity_ids = [
      var.user_assigned_identity_id
    ]
  }

  tags = var.tags
}


resource "azurerm_data_factory_credential_user_managed_identity" "this" {
  name            = "cred-${var.data_factory_name}"
  data_factory_id = azurerm_data_factory.this.id
  identity_id     = var.user_assigned_identity_id
  description     = "User-assigned managed identity credential for ADF linked services"
}

resource "azurerm_data_factory_integration_runtime_azure" "managed_vnet" {
  name            = var.integration_runtime_name
  data_factory_id = azurerm_data_factory.this.id
  location        = var.location

  virtual_network_enabled = true

  depends_on = [
    azurerm_data_factory.this
  ]
}
