variable "subscription_id" {
  type        = string
  description = "Azure Subscription ID"
}

variable "tenant_id" {
  type        = string
  description = "Azure Tenant ID"
}

variable "client_id" {
  type        = string
  description = "Azure Service Principal Client ID"
}

variable "client_secret" {
  type        = string
  sensitive   = true
  description = "Azure Service Principal Client Secret"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region for the resources"
}

variable "aks_name" {
  type        = string
  description = "AKS cluster name"
}

variable "aks_dns_prefix" {
  type        = string
  description = "DNS prefix for the AKS cluster"
}

variable "node_pool_name" {
  type        = string
  description = "Name of the AKS node pool"
}

variable "node_count" {
  type        = number
  description = "Number of nodes in the node pool"
}

variable "vm_size" {
  type        = string
  description = "VM size for the node pool"
}

# ACR-related variables (optional for later)

# variable "acr_name" {
#   type        = string
#   description = "Name of the Azure Container Registry"
# }

# variable "acr_resource_group" {
#   type        = string
#   description = "Resource group name where ACR is located"
# }
