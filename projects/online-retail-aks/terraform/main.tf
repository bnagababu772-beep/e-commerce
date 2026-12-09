terraform {
  required_version = ">= 1.5.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }

resource "azurerm_resource_group" "main" {
  name = "rg-retail-aks-demo"
  location = "UAE North"
}
resource "azurerm_virtual_network" "main" {
  name = "vnet-retail-demo"
  address_space = ["10.20.0.0/16"]
  location = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}
resource "azurerm_subnet" "aks" {
  name = "snet-aks"
  resource_group_name = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes = ["10.20.1.0/24"]
}
resource "azurerm_container_registry" "main" {
  name = "REPLACE_WITH_UNIQUE_ACR_NAME"
  resource_group_name = azurerm_resource_group.main.name
  location = azurerm_resource_group.main.location
  sku = "Basic"
  admin_enabled = false
}
resource "azurerm_kubernetes_cluster" "main" {
  name = "aks-retail-demo"
  location = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  dns_prefix = "retail-demo"
  default_node_pool { name = "system"; node_count = 2; vm_size = "Standard_B2s"; vnet_subnet_id = azurerm_subnet.aks.id }
  identity { type = "SystemAssigned" }
  network_profile { network_plugin = "azure"; load_balancer_sku = "standard" }
}
resource "azurerm_role_assignment" "aks_acr_pull" {
  scope = azurerm_container_registry.main.id
  role_definition_name = "AcrPull"
  principal_id = azurerm_kubernetes_cluster.main.kubelet_identity[0].object_id
}
output "aks_name" { value = azurerm_kubernetes_cluster.main.name }
output "acr_login_server" { value = azurerm_container_registry.main.login_server }
