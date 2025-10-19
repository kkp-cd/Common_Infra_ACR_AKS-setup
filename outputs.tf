#output "aks_name" {
#  description = "AKS cluster name"
#  value       = azurerm_kubernetes_cluster.aks.name
#}

#output "aks_rg" {
#  description = "AKS resource group"
#  value       = azurerm_kubernetes_cluster.aks.resource_group_name
#}

#output "kube_config" {
#  description = "Kubeconfig block"
#  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
#  sensitive   = true
#}
