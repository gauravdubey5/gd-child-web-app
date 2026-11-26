# gd-child-web-app: Azure Web App Terraform Module

This child module creates and manages Azure Linux and Windows Web Apps (`azurerm_linux_web_app` and `azurerm_windows_web_app`) with HTTPS enforcement, TLS 1.2, Managed Identity, and optional VNet integration.

Part of the **Azure Parent–Child Infrastructure Architecture** under GitHub account `gauravdubey5`.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `web_apps` | Mapping of Web App configurations (`name`, `resource_group_name`, `location`, `service_plan_id` or `service_plan_name`, optional `os_type`, `app_settings`, etc.) | `any` | `{}` | yes |

## Outputs

| Name | Description |
|------|-------------|
| `linux_web_apps` | The created Linux Web Apps (marked sensitive) |
| `windows_web_apps` | The created Windows Web Apps (marked sensitive) |
| `web_app_ids` | Non-sensitive map of Web App resource IDs |
| `web_app_default_hostnames` | Non-sensitive map of default hostnames |
