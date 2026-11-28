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
  description = "Soft-delete retention period, set when the vault is created."
  type        = number
}

variable "purge_protection_enabled" {
  description = "Whether to enable irreversible purge protection."
  type        = bool
}

variable "public_network_access_enabled" {
  description = "Whether public network access is enabled."
  type        = bool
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

variable "tags" {
  description = "Tags applied to the vault."
  type        = map(string)
}
