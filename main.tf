resource "azurerm_monitor_activity_log_alert" "this" {
  name                = local.name
  resource_group_name = var.resource_group_name
  description         = var.description
  enabled             = var.enabled
  tags                = local.tags
  location            = var.location
  scopes              = var.scopes
  criteria {
    category          = var.category
    operation_name    = var.operation_name
    status            = var.status
    level             = var.level
    caller            = var.caller
    resource_type     = var.resource_type
    resource_provider = var.resource_provider
    dynamic "resource_health" {
      for_each = var.resource_health[*]
      content {
        current  = resource_health.value.current
        previous = resource_health.value.previous
        reason   = resource_health.value.reason
      }
    }
    dynamic "service_health" {
      for_each = var.service_health[*]
      content {
        events    = service_health.value.events
        locations = service_health.value.locations
        services  = service_health.value.services
      }
    }
  }
  dynamic "action" {
    for_each = var.action_group_ids
    content {
      action_group_id    = action.value
      webhook_properties = var.webhook_properties
    }
  }
}
