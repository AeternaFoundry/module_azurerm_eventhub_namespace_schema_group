variable "eventhub_namespace_schema_groups" {
  description = <<EOT
Map of eventhub_namespace_schema_groups, attributes below
Required:
    - name
    - namespace_id
    - schema_compatibility
    - schema_type
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name                 = string
    namespace_id         = string
    schema_compatibility = string
    schema_type          = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_schema_groups : (
        can(regex("^[a-zA-Z0-9]([-._a-zA-Z0-9]{0,254}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "The schema group name can contain only letters, numbers, periods (.), hyphens (-),and underscores (_), up to 256 characters, and it must begin and end with a letter or number."
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_schema_groups : (
        contains(["Backward", "Forward", "None"], v.schema_compatibility)
      )
    ])
    error_message = "must be one of: Backward, Forward, None"
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_schema_groups : (
        contains(["Unknown", "Avro", "Json"], v.schema_type)
      )
    ])
    error_message = "must be one of: Unknown, Avro, Json"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

