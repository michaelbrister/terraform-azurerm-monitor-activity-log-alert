# Azure Monitor activity log alert

Create an activity alert on resource, resource group or subscription IDs. Filter administrative operations, resource health transitions or service events, and route them to shared action groups.

## Example

Replace the sample IDs with outputs from the resources in your stack.

```hcl
module "activity_log_alert" {
  source              = "../../terraform-azurerm-monitor-activity-log-alert"
  workload            = "orders"
  environment         = "dev"
  rule_name           = "sample"
  resource_group_name = "rg-orders"
  action_group_ids    = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Insights/actionGroups/ag-orders"]
  scopes              = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders"]
  category            = "ResourceHealth"
  resource_health     = { current = ["Unavailable"] }
}
```

Terraform 1.9+ and AzureRM ~> 4.81 are required. Configure the provider in the caller. The module exports `id` and `name`. Use `name_override` for a custom name. Run `cd test && go test -count=1 ./...` for provider-free input checks and mocked plans. Set `TERRATEST_OFFLINE=true` to skip provider checks. No test deploys to Azure.

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions and sibling repositories required alongside this checkout.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_monitor_activity_log_alert.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_activity_log_alert) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_action_group_ids"></a> [action\_group\_ids](#input\_action\_group\_ids) | Action group resource IDs notified by this rule. | `list(string)` | `[]` | no |
| <a name="input_caller"></a> [caller](#input\_caller) | Optional caller event filter. | `string` | `null` | no |
| <a name="input_category"></a> [category](#input\_category) | Activity log event category. | `string` | n/a | yes |
| <a name="input_description"></a> [description](#input\_description) | Explanation included with the alert. | `string` | `null` | no |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | Include standard management tags. | `bool` | `true` | no |
| <a name="input_enabled"></a> [enabled](#input\_enabled) | Enable the resource without changing its Terraform address. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_level"></a> [level](#input\_level) | Optional level event filter. | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure Monitor activity alert location. | `string` | `"global"` | no |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Explicit resource name in place of the generated name. | `string` | `null` | no |
| <a name="input_operation_name"></a> [operation\_name](#input\_operation\_name) | Optional operation name event filter. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group that owns this Azure Monitor resource. | `string` | n/a | yes |
| <a name="input_resource_health"></a> [resource\_health](#input\_resource\_health) | Health transition filters. | `object({ current = optional(set(string)), previous = optional(set(string)), reason = optional(set(string)) })` | `null` | no |
| <a name="input_resource_provider"></a> [resource\_provider](#input\_resource\_provider) | Optional resource provider event filter. | `string` | `null` | no |
| <a name="input_resource_type"></a> [resource\_type](#input\_resource\_type) | Optional resource type event filter. | `string` | `null` | no |
| <a name="input_rule_name"></a> [rule\_name](#input\_rule\_name) | Unique rule suffix such as high-cpu. | `string` | n/a | yes |
| <a name="input_scopes"></a> [scopes](#input\_scopes) | Resource IDs whose activity events are evaluated. | `set(string)` | n/a | yes |
| <a name="input_service_health"></a> [service\_health](#input\_service\_health) | Service event filters. | `object({ events = optional(set(string)), locations = optional(set(string)), services = optional(set(string)) })` | `null` | no |
| <a name="input_status"></a> [status](#input\_status) | Optional status event filter. | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags merged over the workload, environment and Terraform defaults. | `map(string)` | `{}` | no |
| <a name="input_webhook_properties"></a> [webhook\_properties](#input\_webhook\_properties) | Properties passed to each action. | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (activity-<workload>-<environment>[-region][-instance]). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Id. |
| <a name="output_name"></a> [name](#output\_name) | Name. |
<!-- END_TF_DOCS -->