variable "network_manager_security_admin_configurations" {
  description = <<EOT
Map of network_manager_security_admin_configurations, attributes below
Required:
    - name
    - network_manager_id
Optional:
    - apply_on_network_intent_policy_based_services
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                                          = string
    network_manager_id                            = string
    apply_on_network_intent_policy_based_services = optional(list(string))
    description                                   = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_security_admin_configurations : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_security_admin_configurations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.network_manager_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_security_admin_configurations : (
        v.apply_on_network_intent_policy_based_services == null || (alltrue([for x in v.apply_on_network_intent_policy_based_services : contains(["All", "AllowRulesOnly", "None"], x)]))
      )
    ])
    error_message = "must be one of: \"All\", \"AllowRulesOnly\", \"None\""
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_security_admin_configurations : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

