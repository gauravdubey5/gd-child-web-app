output "linux_web_apps" {
  description = "The created Linux Web Apps."
  value       = azurerm_linux_web_app.linux_apps
  sensitive   = true
}

output "windows_web_apps" {
  description = "The created Windows Web Apps."
  value       = azurerm_windows_web_app.windows_apps
  sensitive   = true
}

output "web_app_ids" {
  description = "Map of Web App resource IDs."
  value = merge(
    { for k, v in azurerm_linux_web_app.linux_apps : k => v.id },
    { for k, v in azurerm_windows_web_app.windows_apps : k => v.id }
  )
}

output "web_app_default_hostnames" {
  description = "Map of Web App default hostnames."
  value = merge(
    { for k, v in azurerm_linux_web_app.linux_apps : k => v.default_hostname },
    { for k, v in azurerm_windows_web_app.windows_apps : k => v.default_hostname }
  )
}
