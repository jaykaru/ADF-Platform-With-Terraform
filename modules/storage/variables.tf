variable "name" {
  description = "Globally unique storage account name (3-24 lowercase letters and numbers)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "The storage account name must contain 3-24 lowercase letters and numbers."
  }
}

variable "resource_group_name" {
  description = "Resource group that holds the storage account."
  type        = string
}

variable "location" {
  description = "Azure region for the storage account."
  type        = string
}

variable "tags" {
  description = "Tags applied to the storage account."
  type        = map(string)
}

variable "account_replication_type" {
  description = "Replication type, for example LRS or GRS."
  type        = string
  default     = "LRS"
  validation {
    condition = contains(
      ["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"],
      var.account_replication_type
    )

    error_message = "Replication must be LRS, GRS, RAGRS, ZRS, GZRS or RAGZRS."
  }
}

variable "public_network_access_enabled" {
  description = "Whether the storage account accepts traffic from public networks."
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "Days to keep deleted blobs and containers."
  type        = number
  default     = 7
}

variable "container_names" {
  description = "Names of the private ADLS Gen2 containers (file systems) to create."
  type        = list(string)
  default     = ["raw", "curated"]

  validation {
    condition     = alltrue([for c in var.container_names : can(regex("^[a-z0-9]([a-z0-9-]{1,61}[a-z0-9])$", c)) && !strcontains(c, "--")])
    error_message = "Container names must be 3-63 lowercase letters, numbers, or non-consecutive hyphens, and start and end with a letter or number."
  }
}