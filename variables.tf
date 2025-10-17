variable "location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
}

variable "aks_name" {
  description = "Name of the AKS cluster"
  type        = string
}

variable "aks_dns_prefix" {
  description = "DNS prefix for AKS"
  type        = string
}

variable "node_pool_name" {
  description = "Node pool name for AKS"
  type        = string
  default     = "default"
}

variable "node_count" {
  description = "Number of AKS nodes"
  type        = number
  default     = 2
}

variable "vm_size" {
  description = "VM size for AKS nodes"
  type        = string
  default     = "Standard_DS2_v2"
}

# Optional: if you plan to use ACR later
# variable "acr_name" {
#   description = "Name of the existing ACR"
#   type        = string
# }

# variable "acr_resource_group" {
#   description = "Resource group of the existing ACR"
#   type        = string
# }
