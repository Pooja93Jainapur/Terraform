output "service_plan_id" {
  value = azurerm_service_plan.plan.id
}

output "app_service_url" {
  value = azurerm_linux_web_app.app.default_hostname
}

output "app_service_name" {
  value = azurerm_linux_web_app.app.name
}

