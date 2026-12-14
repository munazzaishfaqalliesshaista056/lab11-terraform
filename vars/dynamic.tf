variable "optional_tag" {
  type    = string
  default = null
}

variable "anything" {
  type    = any
  default = null
}

locals {
  base_tags  = var.tags
  extra_tags = var.optional_tag != null ? { Custom = var.optional_tag } : {}
  all_tags   = merge(local.base_tags, local.extra_tags)
}

output "server_tags" {
  value = local.all_tags
}

output "anything_out" {
  value = var.anything
}
