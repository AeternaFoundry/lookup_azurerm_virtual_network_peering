variable "virtual_network_peering_lookup" {
  description = <<EOT
Map of virtual_network_peering_lookup, attributes below
Required:
    - name
    - virtual_network_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name               = string
    virtual_network_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_network_peering_lookup : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

