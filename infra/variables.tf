variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "vpc_cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_cidr_block" {
  type    = string
  default = "10.0.10.0/24"
}

variable "avail_zone" {
  type    = string
  default = "ap-south-1a"
}

variable "env_prefix" {
  type    = string
  default = "dev"
}

variable "my_ip" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
