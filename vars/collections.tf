variable "tags" {
  type = map(string)
  default = {
    Project = "webapp"
    Owner   = "BSE-5B"
  }
}

variable "server_config" {
  type = object({
    name    = string
    storage = number
    public  = bool
  })
  default = {
    name    = "web-01"
    storage = 20
    public  = true
  }
}

variable "server_names" {
  type    = list(string)
  default = ["web-1", "web-2", "web-1"]
}

variable "server_metadata" {
  type    = tuple([string, number, bool])
  default = ["web-01", 80, true]
}

variable "zones" {
  type    = set(string)
  default = ["ap-south-1a", "ap-south-1b", "ap-south-1a"]
}

output "collections" {
  value = {
    owner        = var.tags["Owner"]
    config_name  = var.server_config.name
    first_server = var.server_names[0]
    unique_names = distinct(var.server_names)
    all_names    = concat(var.server_names, ["web-3"])
    n_list       = length(var.server_names)
    meta_port    = var.server_metadata[1]
    zones        = var.zones
    n_set        = length(var.zones)
  }
}
