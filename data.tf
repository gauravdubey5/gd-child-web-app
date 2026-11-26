data "azurerm_service_plan" "plans" {
  for_each            = { for k, v in var.web_apps : k => v if lookup(v, "service_plan_id", null) == null && lookup(v, "service_plan_name", null) != null }
  name                = each.value.service_plan_name
  resource_group_name = lookup(each.value, "service_plan_resource_group_name", each.value.resource_group_name)
}
