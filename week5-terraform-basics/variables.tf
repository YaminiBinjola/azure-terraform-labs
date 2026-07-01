variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-terraform-lab"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = string
  default     = "10.0.0.0/16"
}