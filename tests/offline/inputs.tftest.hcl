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

run "name" {
  command = plan
  assert {
    condition     = local.name == "activity-orders-dev-sample"
    error_message = "Unexpected resource name."
  }
}
run "invalid" {
  command = plan
  variables {
    category = "Invalid"
  }
  expect_failures = [var.category]
}
