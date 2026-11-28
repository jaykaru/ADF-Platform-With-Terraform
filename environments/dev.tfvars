    resource_group_name  = "rg-adfdemo-dev"
    location             = "francecentral"
    environment          = "dev"
    project_name         = "adfdemo"

    # Storage Account Settings (ADLS Gen2 + raw/curated containers)
    storage_account_name                  = "stadfdatadevfrc001"
    storage_public_network_access_enabled = true
    account_replication_type              = "LRS"
    soft_delete_retention_days            = 7
    container_names                       = ["raw", "curated"]

    # Key Vault Settings (Safe to leave here even while module is commented out)
    key_vault_name                        = "kv-adf-platform-dev01" # Must be globally unique!
    key_vault_soft_delete_retention_days    = 7     # Minimum allowed (7 days) so deleted test vaults clear out fast
    key_vault_purge_protection_enabled      = false # Keep FALSE in Dev so you can destroy/recreate freely!
    key_vault_public_network_access_enabled = true  # Keep TRUE in Dev so you & ADF can access it without Private Endpoints
    # key_vault_admin_object_ids = ["your-personal-entra-user-object-id-here"]

    
    
    
    
    
    
    
