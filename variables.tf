variable "automation_dsc_configurations" {
  description = <<EOT
Map of automation_dsc_configurations, attributes below
Required:
    - automation_account_name
    - content_embedded
    - location
    - name
    - resource_group_name
Optional:
    - description
    - log_verbose
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    automation_account_name = string
    content_embedded        = string
    location                = string
    name                    = string
    resource_group_name     = string
    description             = optional(string)
    log_verbose             = optional(bool)
    tags                    = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        can(regex("^[a-zA-Z0-9_]{1,64}$", v.name))
      )
    ])
    error_message = "The name length must be from 1 to 64 characters. The name can only contain letters, numbers and underscores."
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{4,48}[0-9a-zA-Z]$", v.automation_account_name))
      )
    ])
    error_message = "The account name must start with a letter or number.  The account name can contain letters, numbers, and dashes. The final character must be a letter or a number. The account name length must be from 6 to 50 characters."
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        length(v.content_embedded) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_dsc_configurations : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

