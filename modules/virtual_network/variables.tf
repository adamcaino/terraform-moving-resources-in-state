# Resource Group and naming variables
variable "resource_group_name" {
  description = "The name of the Resource Group in which to create the Virtual Network."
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

variable "instance" {
  description = "An instance identifier to distinguish multiple deployments."
  type        = string
  default     = "01"
}

# Virtual Network specific variables
variable "name" {
  description = "The name of the Virtual Network to deploy."
  type        = string
}

variable "address_space" {
  description = "The address space that is used by the Virtual Network."
  type        = list(string)
}
