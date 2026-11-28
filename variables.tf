variable "resource_group_name" {
  description = "Name of the platform resource group."
  type        = string
}

variable "location" {
  description = "Azure region for the platform resources."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be dev, test or prod."
  }
}

variable "project_name" {
  description = "Short project name used in resource naming."
  type        = string
}


variable "storage_account_name" {
  description = "Name of the ADF data storage account."
  type        = string
}

variable "storage_public_network_access_enabled" {
  description = "Allow public network access to data storage until private connectivity is ready."
  type        = bool
  default     = true
}

variable "account_replication_type" {
  description = "Replication type for the platform Storage Account."
  type        = string
  default     = "LRS"
}

variable "soft_delete_retention_days" {
  description = "Number of days deleted Storage objects are retained."
  type        = number
  default     = 7
}

variable "container_names" {
  description = "ADLS Gen2 containers created for the platform."
  type        = list(string)
  default     = ["raw", "curated"]
}

# variable "key_vault_name" {
#   description = "Globally unique Key Vault name for this environment."
#   type        = string

#   validation {
#     condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{1,22}[a-zA-Z0-9]$", var.key_vault_name)) && !strcontains(var.key_vault_name, "--")
#     error_message = "The Key Vault name must be 3-24 letters, numbers or non-consecutive hyphens, start with a letter, and end with a letter or number."
#   }
# }

# variable "key_vault_soft_delete_retention_days" {
#   description = "Number of days to retain soft-deleted Key Vault objects; cannot be changed after vault creation."
#   type        = number
#   default     = 7

#   validation {
#     condition     = var.key_vault_soft_delete_retention_days >= 7 && var.key_vault_soft_delete_retention_days <= 90 && floor(var.key_vault_soft_delete_retention_days) == var.key_vault_soft_delete_retention_days
#     error_message = "Key Vault soft-delete retention must be a whole number from 7 to 90 days."
#   }
# }

# variable "key_vault_purge_protection_enabled" {
#   description = "Enable irreversible Key Vault purge protection after the retention policy is approved."
#   type        = bool
#   default     = false
# }

# variable "key_vault_public_network_access_enabled" {
#   description = "Allow public Key Vault access until private connectivity is ready."
#   type        = bool
#   default     = true
# }


# Object IDs of users or security groups allowed to view and create secrets in the Azure Portal.
# variable "key_vault_admin_object_ids" {
#   description = "Entra ID Object IDs (users or security groups) allowed to view and create secrets in the Azure Portal."
#   type        = list(string)
#   default     = []
# }
