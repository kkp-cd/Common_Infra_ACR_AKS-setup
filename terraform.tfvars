resource_group_name = "krishna-kiran"
location            = "East US 2"
aks_name            = "aks-krishna-kiran"
aks_dns_prefix      = "aksdns"
node_pool_name      = "krishnanode"  #lowercase and max 12 characters only
node_count          = 2
vm_size             = "Standard_D2s_v3"

# ACR vars (used later)
acr_name            = "krishna-kiran-acr2"
# acr_resource_group  = "acr-resource-group"
