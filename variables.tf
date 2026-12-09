variable "consumption_budget_resource_group_lookup" {
  description = <<EOT
Map of consumption_budget_resource_group_lookup, attributes below
Required:
    - name
    - resource_group_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name              = string
    resource_group_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.consumption_budget_resource_group_lookup : (
        can(regex("^[-_a-zA-Z0-9]{1,63}$", v.name))
      )
    ])
    error_message = "The consumption budget name can contain only letters, numbers, underscores, and hyphens. The consumption budget name be between 1 and 63 characters long."
  }
}

