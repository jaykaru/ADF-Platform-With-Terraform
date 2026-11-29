variable "name" {
  description = "Globally unique Key Vault name."
  type        = string
}

variable "location" {
  description = "Azure region for the vault."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the vault."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID."
  type        = string
}

variable "key_vault_name" {
  description = "Globally unique Key Vault name for this environment."
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{1,22}[a-zA-Z0-9]$", var.key_vault_name)) && !strcontains(var.key_vault_name, "--")
    error_message = "The Key Vault name must be 3-24 letters, numbers or non-consecutive hyphens, start with a letter, and end with a letter or number."
  }
}

variable "key_vault_soft_delete_retention_days" {
  description = "Number of days to retain soft-deleted Key Vault objects; cannot be changed after vault creation."
  type        = number


  validation {
    condition     = var.key_vault_soft_delete_retention_days >= 7 && var.key_vault_soft_delete_retention_days <= 90 && floor(var.key_vault_soft_delete_retention_days) == var.key_vault_soft_delete_retention_days
    error_message = "Key Vault soft-delete retention must be a whole number from 7 to 90 days."
  }
}

variable "key_vault_purge_protection_enabled" {
  description = "Enable irreversible Key Vault purge protection after the retention policy is approved."
  type        = bool
}

variable "key_vault_public_network_access_enabled" {
  description = "Allow public Key Vault access until private connectivity is ready."
  type        = bool
}





variable "tags" {
  description = "Tags applied to the vault."
  type        = map(string)
}
