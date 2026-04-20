locals {
  current_ip  = chomp(data.http.this.response_body)
  allowed_ips = concat(var.allowed_ips, [local.current_ip])
  suffix      = var.add_suffix ? "-${random_bytes.suffix[0].hex}" : ""
}

resource "random_bytes" "suffix" {
  count  = var.add_suffix ? 1 : 0
  length = 4
}

data "http" "this" {
  url = "https://ipv4.icanhazip.com"
}
