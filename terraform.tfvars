resource_group_name = "krishna-sachin"
location            = "West US 3"
aks_name            = "aks-krishna-sachin"
aks_dns_prefix      = "aksdnssac"
node_pool_name      = "sachinnode"  #lowercase and max 12 characters only
node_count          = 2
vm_size             = "Standard_D2s_v3"

# ACR vars (used later)
acr_name            = "myacrkrishnasachin30"
# acr_resource_group  = "acr-resource-group"
