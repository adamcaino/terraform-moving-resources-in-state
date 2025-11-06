# Global and naming variables
variable "subscription_id" {
  description = "The Subscription ID to deploy resources into."
  type        = string
}

variable "environment" {
  description = "The environment for the resources (e.g., dev, prd)."
  type        = string
  default     = "dev"
}

variable "location" {
  description = "The Azure region to deploy resources into."
  type = object({
    name  = string
    short = string
  })
  default = {
    name  = "UK South"
    short = "uks"
  }
}

# Workload-specific variables
variable "workload_name" {
  description = "The name of the workload for naming resources."
  type        = string
  default     = "move-resources-demo"
}

# Virtual Network variables
variable "vnet_hub_address_space" {
  description = "The address space for the hub virtual network."
  type        = string
  default     = "10.0.0.0/16"
}
