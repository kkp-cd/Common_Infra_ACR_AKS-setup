terraform {
  required_version = ">= 1.5.0"

  backend "azurerm" {
    resource_group_name  = "krishna-kiran"       # Existing RG for backend
    storage_account_name = "tfstateaksacr"       # Existing storage account
    container_name       = "aksacrtfstate"      # Existing container
    key                  = "sacinfra.terraform.tfstate"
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

# Resource Group
resource "azurerm_resource_group" "rg" {
  #name     = "krishna-kiran"  # Existing RG
  location = var.location
  # If you want Terraform to create a new RG, uncomment below:
  name     = var.resource_group_name
#}


#data "azurerm_resource_group" "rg" {
#  name = "krishna-kiran"
#}

#Azure Container Registry
resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = var.azurerm_resource_group.rg.name
  location            = var.azurerm_resource_group.rg.location
  sku                 = "Basic"
  admin_enabled       = true
 }

# AKS Cluster
resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = var.azurerm_resource_group.rg.location
  resource_group_name = var.azurerm_resource_group.rg.name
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
  node_resource_group = "krishna-sachin-node"

  depends_on = [
  azurerm_container_registry.acr
  ]
}

# Grant AKS permission to pull images from ACR
resource "azurerm_role_assignment" "aks_acr_pull" {
  principal_id         = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
  role_definition_name = "AcrPullSac"
  scope = azurerm_container_registry.acr.id
}


# Resource Group
#resource "azurerm_resource_group" "rg" {
 # name     = "krishna-kiran"  # Existing RG
  #location = var.location
  # If you want Terraform to create a new RG, uncomment below:
  # name     = var.resource_group_name
#}

# Key-vault setup

resource "azurerm_key_vault" "kv" {
  name                        = "kv-proj-${random_string.suffix.result}"
  location                    = var.azurerm_resource_group.rg.location
  resource_group_name         = var.azurerm_resource_group.rg.name
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  sku_name                    = "standard"
  soft_delete_enabled         = true
  purge_protection_enabled    = true

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "get",
      "list",
      "create",
      "delete"
    ]

    secret_permissions = [
      "get",
      "list",
      "set",
      "delete"
    ]
  }

}

data "azurerm_client_config" "current" {}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}
