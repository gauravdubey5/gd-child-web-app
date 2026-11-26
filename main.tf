resource "azurerm_linux_web_app" "linux_apps" {
  for_each                      = { for k, v in var.web_apps : k => v if lookup(v, "os_type", "Linux") == "Linux" }
  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  service_plan_id               = lookup(each.value, "service_plan_id", null) != null ? each.value.service_plan_id : data.azurerm_service_plan.plans[each.key].id
  https_only                    = lookup(each.value, "https_only", true)
  public_network_access_enabled = lookup(each.value, "public_network_access_enabled", true)
  virtual_network_subnet_id     = lookup(each.value, "virtual_network_subnet_id", null)
  app_settings                  = lookup(each.value, "app_settings", {})

  site_config {
    always_on           = lookup(each.value, "always_on", false)
    minimum_tls_version = lookup(each.value, "minimum_tls_version", "1.2")
    ftps_state          = lookup(each.value, "ftps_state", "Disabled")

    dynamic "application_stack" {
      for_each = lookup(each.value, "application_stack", null) != null ? [each.value.application_stack] : []
      content {
        python_version = lookup(application_stack.value, "python_version", null)
        node_version   = lookup(application_stack.value, "node_version", null)
        dotnet_version = lookup(application_stack.value, "dotnet_version", null)
        java_version   = lookup(application_stack.value, "java_version", null)
      }
    }
  }

  dynamic "identity" {
    for_each = lookup(each.value, "identity_type", "SystemAssigned") != null ? [lookup(each.value, "identity_type", "SystemAssigned")] : []
    content {
      type         = identity.value
      identity_ids = lookup(each.value, "identity_ids", null)
    }
  }

  tags = lookup(each.value, "tags", {})
}

resource "azurerm_windows_web_app" "windows_apps" {
  for_each                      = { for k, v in var.web_apps : k => v if lookup(v, "os_type", "Linux") == "Windows" }
  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  service_plan_id               = lookup(each.value, "service_plan_id", null) != null ? each.value.service_plan_id : data.azurerm_service_plan.plans[each.key].id
  https_only                    = lookup(each.value, "https_only", true)
  public_network_access_enabled = lookup(each.value, "public_network_access_enabled", true)
  virtual_network_subnet_id     = lookup(each.value, "virtual_network_subnet_id", null)
  app_settings                  = lookup(each.value, "app_settings", {})

  site_config {
    always_on           = lookup(each.value, "always_on", false)
    minimum_tls_version = lookup(each.value, "minimum_tls_version", "1.2")
    ftps_state          = lookup(each.value, "ftps_state", "Disabled")

    dynamic "application_stack" {
      for_each = lookup(each.value, "application_stack", null) != null ? [each.value.application_stack] : []
      content {
        dotnet_version = lookup(application_stack.value, "dotnet_version", null)
        node_version   = lookup(application_stack.value, "node_version", null)
        java_version   = lookup(application_stack.value, "java_version", null)
      }
    }
  }

  dynamic "identity" {
    for_each = lookup(each.value, "identity_type", "SystemAssigned") != null ? [lookup(each.value, "identity_type", "SystemAssigned")] : []
    content {
      type         = identity.value
      identity_ids = lookup(each.value, "identity_ids", null)
    }
  }

  tags = lookup(each.value, "tags", {})
}
