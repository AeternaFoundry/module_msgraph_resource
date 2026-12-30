variable "resources" {
  description = <<EOT
Map of resources, attributes below
Required:
    - url
Optional:
    - api_version
    - body
    - create_method
    - create_query_parameters
    - delete_query_parameters
    - ignore_missing_property
    - read_query_parameters
    - response_export_values
    - retry
    - update_method
    - update_query_parameters
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    url                     = string
    api_version             = optional(string)
    body                    = optional(any)
    create_method           = optional(string)
    create_query_parameters = optional(map(any))
    delete_query_parameters = optional(map(any))
    ignore_missing_property = optional(bool)
    read_query_parameters   = optional(map(any))
    response_export_values  = optional(map(string))
    retry = optional(object({
      error_message_regex = list(string)
    }))
    update_method           = optional(string)
    update_query_parameters = optional(map(any))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resources : (
        v.api_version == null || (contains(["v1.0", "beta"], v.api_version))
      )
    ])
    error_message = "must be one of: \"v1.0\", \"beta\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resources : (
        v.retry == null || (length(distinct(v.retry.error_message_regex)) == length(v.retry.error_message_regex))
      )
    ])
    error_message = "must not contain duplicate values"
  }
  validation {
    condition = alltrue([
      for k, v in var.resources : (
        v.retry == null || (length(v.retry.error_message_regex) >= 1)
      )
    ])
    error_message = "must have at least 1 elements"
  }
  validation {
    condition = alltrue([
      for k, v in var.resources : (
        v.update_method == null || (contains(["PATCH", "PUT"], v.update_method))
      )
    ])
    error_message = "must be one of: \"PATCH\", \"PUT\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resources : (
        v.create_method == null || (contains(["POST", "PUT"], v.create_method))
      )
    ])
    error_message = "must be one of: \"POST\", \"PUT\""
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

