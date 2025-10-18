terraform {
  required_version = ">= 1.5.0"

  backend "azurerm" {
    resource_group_name  = "krishna-kiran"       # Existing RG for backend
    storage_account_name = "tfstateaksacr"       # Existing storage account
    container_name       = "aksacrtfstate"      # Existing container
    key                  = "infra.terraform.tfstate"
    use_azuread_auth     = true
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      }
  }
}

provider "azurerm" {
  features {}
}

data "azurerm_resource_group" "rg" {
  name = "krishna-kiran"
}

data "azurerm_container_registry" "acr" {
  name                = "myacrkrishnakiran"
  resource_group_name = data.azurerm_resource_group.rg.name
}


# AKS Cluster
resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  dns_prefix          = var.aks_dns_prefix

   default_node_pool {
    name       = var.node_pool_name
    node_count = var.node_count
    vm_size    = var.vm_size
  }

  identity {
    type = "SystemAssigned"
  }
  # Specify custom RG for AKS managed resources (VMSS, LB, etc.) 
  #by default RG for node poll is ‘MC_<cluster-name>_<resource-group>_<location>’
  node_resource_group = "krishna-kiran-node"

  depends_on = [
  data.azurerm_container_registry.acr
  ]
}

# Grant AKS permission to pull images from ACR
resource "azurerm_role_assignment" "aks_acr_pull" {
  principal_id         = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
  role_definition_name = "AcrPull"
  scope = data.azurerm_container_registry.acr.id
}


# Resource Group
#resource "azurerm_resource_group" "rg" {
 # name     = "krishna-kiran"  # Existing RG
  #location = var.location
  # If you want Terraform to create a new RG, uncomment below:
  # name     = var.resource_group_name
#}

# Azure Container Registry
#resource "azurerm_container_registry" "acr" {
#  name                = "myacrkrishnakiran"       # Existing ACR
#  resource_group_name = azurerm_resource_group.rg.name
#  location            = azurerm_resource_group.rg.location
#  sku                 = "Basic"
#  admin_enabled       = true

  # If you want Terraform to create a new ACR, uncomment below:
  # name = var.acr_name
#}

