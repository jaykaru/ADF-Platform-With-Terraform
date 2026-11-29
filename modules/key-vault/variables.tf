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

variable "soft_delete_retention_days" {
  description = "Number of days to retain soft-deleted Key Vault objects; cannot be changed after vault creation."
  type        = number


  validation {
    condition     = var.soft_delete_retention_days >= 7 && var.soft_delete_retention_days <= 90 && floor(var.soft_delete_retention_days) == var.soft_delete_retention_days
    error_message = "Key Vault soft-delete retention must be a whole number from 7 to 90 days."
  }
}

variable "purge_protection_enabled" {
  description = "Enable irreversible Key Vault purge protection after the retention policy is approved."
  type        = bool
}

variable "public_network_access_enabled" {
  description = "Allow public Key Vault access until private connectivity is ready."
  type        = bool
}

variable "tags" {
  description = "Tags applied to the vault."
  type        = map(string)
}
