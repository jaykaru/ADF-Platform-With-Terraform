# Add Data Factory module input variables here.
variable "data_factory_name" {
  type = string
  validation {
    condition     = can(regex("^[A-Za-z0-9]([A-Za-z0-9-]{1,61}[A-Za-z0-9])$", var.data_factory_name)) && !strcontains(var.data_factory_name, "--")
    error_message = "The Data Factory name must be 3-63 letters, numbers, or non-consecutive hyphens, and start and end with a letter or number."
  }
}

variable "resource_group_name" {
  type = string
}

variable "user_assigned_identity_id" {
  description = "Resource ID of the user assigned managed identity"
  type        = string
}

variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "integration_runtime_name" {
  description = "Name of the Azure Integration Runtime using the ADF Managed Virtual Network."
  type        = string
}