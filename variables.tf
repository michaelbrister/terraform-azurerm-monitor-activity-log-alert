variable "workload" {
  description = "Short workload or application name used in CAF naming (activity-<workload>-<environment>[-region][-instance])."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.workload))) && !strcontains(var.workload, "--")
    error_message = "workload must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.environment))) && !strcontains(var.environment, "--")
    error_message = "environment must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "location_short" {
  description = "Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter."
  type        = string
  default     = null

  validation {
    condition     = var.location_short == null ? true : can(regex("^[a-z0-9]{2,8}$", lower(var.location_short)))
    error_message = "location_short must be 2 to 8 alphanumeric characters (e.g., eus, eus2, weu)."
  }
}

variable "instance" {
  description = "Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01)."
  type        = string
  default     = null

  validation {
    condition     = var.instance == null ? true : can(regex("^[a-z0-9]{1,6}$", lower(var.instance)))
    error_message = "instance must be 1 to 6 alphanumeric characters (e.g., 001)."
  }
}


variable "resource_group_name" {
  description = "Resource group that owns this Azure Monitor resource."
  type        = string
}

variable "name_override" {
  description = "Explicit resource name in place of the generated name."
  type        = string
  default     = null
  validation {
    condition     = var.name_override == null ? true : trimspace(var.name_override) != ""
    error_message = "name_override cannot be blank."
  }
}

variable "enabled" {
  description = "Enable the resource without changing its Terraform address."
  type        = bool
  default     = true
  nullable    = false
}

variable "tags" {
  description = "Tags merged over the workload, environment and Terraform defaults."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "rule_name" {
  description = "Unique rule suffix such as high-cpu."
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", var.rule_name))
    error_message = "Use alphanumeric words separated by single hyphens."
  }
}

variable "description" {
  description = "Explanation included with the alert."
  type        = string
  default     = null
}

variable "action_group_ids" {
  description = "Action group resource IDs notified by this rule."
  validation {
    condition     = alltrue([for id in var.action_group_ids : can(regex("(?i)^/subscriptions/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/resourcegroups/[^/]+/providers/microsoft[.]insights/actiongroups/[^/]+$", id))]) && length(distinct([for id in var.action_group_ids : lower(id)])) == length(var.action_group_ids)
    error_message = "Supply unique Microsoft.Insights action group IDs."
  }
  type     = list(string)
  default  = []
  nullable = false
}


variable "enable_default_tags" {
  description = "Include standard management tags."
  type        = bool
  default     = true
  nullable    = false
}

variable "scopes" {
  description = "Resource IDs whose activity events are evaluated."
  type        = set(string)
  nullable    = false
  validation {
    condition     = length(var.scopes) > 0
    error_message = "Provide at least one activity scope."
  }
}

variable "location" {
  description = "Azure Monitor activity alert location."
  type        = string
  default     = "global"
  nullable    = false
}

variable "category" {
  description = "Activity log event category."
  type        = string
  nullable    = false
  validation {
    condition     = contains(["Administrative", "Security", "ServiceHealth", "Alert", "Recommendation", "Policy", "Autoscale", "ResourceHealth"], var.category)
    error_message = "Unsupported activity log category."
  }
}

variable "operation_name" {
  description = "Optional operation name event filter."
  type        = string
  default     = null
}

variable "status" {
  description = "Optional status event filter."
  type        = string
  default     = null
}

variable "level" {
  description = "Optional level event filter."
  type        = string
  default     = null
}

variable "caller" {
  description = "Optional caller event filter."
  type        = string
  default     = null
}

variable "resource_type" {
  description = "Optional resource type event filter."
  type        = string
  default     = null
}

variable "resource_provider" {
  description = "Optional resource provider event filter."
  type        = string
  default     = null
}

variable "resource_health" {
  description = "Health transition filters."
  type        = object({ current = optional(set(string)), previous = optional(set(string)), reason = optional(set(string)) })
  default     = null
  validation {
    condition     = var.resource_health == null || var.category == "ResourceHealth"
    error_message = "Health filters require ResourceHealth."
  }
}

variable "service_health" {
  description = "Service event filters."
  type        = object({ events = optional(set(string)), locations = optional(set(string)), services = optional(set(string)) })
  default     = null
  validation {
    condition     = var.service_health == null || var.category == "ServiceHealth"
    error_message = "Service filters require ServiceHealth."
  }
}

variable "webhook_properties" {
  description = "Properties passed to each action."
  type        = map(string)
  default     = {}
  nullable    = false
}
