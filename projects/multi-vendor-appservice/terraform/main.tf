terraform {
  required_version = ">= 1.5.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }
resource "azurerm_resource_group" "main" { name = "rg-vendor-app-demo"; location = "UAE North" }
resource "azurerm_service_plan" "main" { name = "asp-vendor-demo"; resource_group_name = azurerm_resource_group.main.name; location = azurerm_resource_group.main.location; os_type = "Linux"; sku_name = "B1" }
resource "azurerm_linux_web_app" "main" {
  name = "REPLACE_WITH_UNIQUE_WEBAPP_NAME"
  resource_group_name = azurerm_resource_group.main.name
  location = azurerm_resource_group.main.location
  service_plan_id = azurerm_service_plan.main.id
  https_only = true
  site_config { always_on = true; application_stack { java_version = "17"; java_server = "JAVA"; java_server_version = "17" } }
  app_settings = { "WEBSITE_RUN_FROM_PACKAGE" = "1" }
}
resource "azurerm_linux_web_app_slot" "staging" {
  name = "staging"
  app_service_id = azurerm_linux_web_app.main.id
  https_only = true
  site_config { always_on = true; application_stack { java_version = "17"; java_server = "JAVA"; java_server_version = "17" } }
}
output "web_app_hostname" { value = azurerm_linux_web_app.main.default_hostname }
