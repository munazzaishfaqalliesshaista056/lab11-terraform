variable "api_token" {
  type      = string
  sensitive = true

  validation {
    condition     = can(regex("^[A-Za-z0-9_-]{12,}$", var.api_token))
    error_message = "api_token must be at least 12 characters of letters, digits, _ or -."
  }
}
