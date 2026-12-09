variable "static_web_app_custom_domains" {
  description = <<EOT
Map of static_web_app_custom_domains, attributes below
Required:
    - domain_name
    - static_web_app_id
    - validation_type
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    domain_name       = string
    static_web_app_id = string
    validation_type   = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.static_web_app_custom_domains : (
        length(v.domain_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.static_web_app_custom_domains : (
        contains(["dns-txt-token", "cname-delegation"], v.validation_type)
      )
    ])
    error_message = "must be one of: dns-txt-token, cname-delegation"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

