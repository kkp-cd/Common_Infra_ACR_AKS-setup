provider "azurerm" {
  features {}
  # Using env vars for auth: ARM_SUBSCRIPTION_ID, ARM_TENANT_ID, ARM_CLIENT_ID, ARM_CLIENT_SECRET
}

#resource "azurerm_resource_group" "rg" {
#  name     = var.resource_group_name
#  location = var.location
#}

#resource "azurerm_kubernetes_cluster" "aks" {
#  name                = var.aks_name
#  location            = azurerm_resource_group.rg.location
#  resource_group_name = azurerm_resource_group.rg.name
#  dns_prefix          = var.aks_dns_prefix

#  default_node_pool {
#    name       = var.node_pool_name
#   node_count = var.node_count
#    vm_size    = var.vm_size
# }

#  identity {
#    type = "SystemAssigned"
#  }

#  network_profile {
#    network_plugin = "azure"
#  }
#}

# Uncomment below if ACR is created and you want AKS to pull images from it

 data "azurerm_container_registry" "acr" {
   name                = var.acr_name
   resource_group_name = var.acr_resource_group
 }

 resource "azurerm_role_assignment" "aks_acr_pull" {
   scope                = data.azurerm_container_registry.acr.id
   role_definition_name = "AcrPull"
   principal_id         = azurerm_kubernetes_cluster.aks.identity[0].principal_id
 }
