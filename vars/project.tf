variable "environment" {
  type    = string
  default = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be dev, test, or prod."
  }
}

variable "project_name" {
  type    = string
  default = "webapp"
}

variable "subnet_count" {
  type    = number
  default = 2
}

variable "monitoring" {
  type    = bool
  default = false
}

locals {
  resource_name      = "${var.project_name}-${var.environment}"
  is_production      = var.environment == "prod"
  monitoring_enabled = local.is_production || var.monitoring
  subnet_names       = [for i in range(var.subnet_count) : "${local.resource_name}-subnet-${i + 1}"]
}

output "project" {
  value = {
    name       = local.resource_name
    production = local.is_production
    monitoring = local.monitoring_enabled
    subnets    = local.subnet_names
  }
}
