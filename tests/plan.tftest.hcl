mock_provider "azurerm" {}
variables {
  workload            = "orders"
  environment         = "dev"
  rule_name           = "sample"
  resource_group_name = "rg-orders"
  action_group_ids    = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Insights/actionGroups/ag-orders"]
  scopes              = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders"]
  category            = "ResourceHealth"
  resource_health     = { current = ["Unavailable"] }
}

run "configuration" {
  command = plan
  assert {
    condition     = one(azurerm_monitor_activity_log_alert.this.criteria).category == "ResourceHealth" && one(azurerm_monitor_activity_log_alert.this.action).action_group_id == var.action_group_ids[0]
    error_message = "Incorrect activity-log-alert configuration."
  }
}
