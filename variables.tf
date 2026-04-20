variable "hetzner_cloud_token" {
  type      = string
  sensitive = true
}

variable "add_suffix" {
  type    = bool
  default = true
}

variable "allowed_ips" {
  type    = list(string)
  default = []
}
