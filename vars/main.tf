variable "subnet_cidr_block" {
  type        = string
  default     = "10.0.1.0/24"
  description = "CIDR block for the subnet"

  validation {
    condition     = can(cidrhost(var.subnet_cidr_block, 0))
    error_message = "Must be a valid IPv4 CIDR block."
  }
}

output "subnet_cidr" {
  value = var.subnet_cidr_block
}
