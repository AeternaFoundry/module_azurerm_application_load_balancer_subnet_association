variable "application_load_balancer_subnet_associations" {
  description = <<EOT
Map of application_load_balancer_subnet_associations, attributes below
Required:
    - application_load_balancer_id
    - name
    - subnet_id
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    application_load_balancer_id = string
    name                         = string
    subnet_id                    = string
    tags                         = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.application_load_balancer_subnet_associations : (
        (length(v.name) >= 1 && length(v.name) <= 64) && (can(regex("^[a-zA-Z0-9]", v.name))) && (can(regex("[a-zA-Z0-9]$", v.name))) && (can(regex("[a-zA-Z0-9_.-]{0,64}", v.name)))
      )
    ])
    error_message = "all of: must be between 1 and 64 characters; the name must begin with a letter or number.; the name must end with a letter or number.; the name may contain only letters, numbers, underscores, periods, or hyphens."
  }
  validation {
    condition = alltrue([
      for k, v in var.application_load_balancer_subnet_associations : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

