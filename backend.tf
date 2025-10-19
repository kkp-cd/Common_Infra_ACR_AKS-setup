terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-rg"        
    storage_account_name = "tfstateaks102025"    
    container_name       = "tfstate"             
    key                  = "aks-cluster.tfstate" 
  }
}
