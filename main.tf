resource "hcloud_ssh_key" "this" {
  name       = "ssh-key-${local.suffix}"
  public_key = file("~/.ssh/hetzner.pub")
}

resource "hcloud_firewall" "this" {
  name = "server-${local.suffix}-firewall"

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "22"
    source_ips = local.allowed_ips
  }

  rule {
    direction  = "in"
    protocol   = "udp"
    port       = "27960"
    source_ips = ["0.0.0.0/0"]
  }

  rule {
    direction       = "out"
    protocol        = "udp"
    port            = "27950"
    destination_ips = ["0.0.0.0/0"]
  }

  rule {
    direction       = "out"
    protocol        = "tcp"
    port            = "443"
    destination_ips = ["0.0.0.0/0"]
  }

  rule {
    direction       = "out"
    protocol        = "tcp"
    port            = "80"
    destination_ips = ["0.0.0.0/0"]
  }

  rule {
    direction       = "out"
    protocol        = "udp"
    port            = "53"
    destination_ips = ["0.0.0.0/0"]
  }
}

resource "hcloud_server" "this" {
  name        = "server-${local.suffix}"
  image       = "debian-13"
  server_type = "cx23"
  location    = "fsn1"
  public_net {
    ipv4_enabled = true
    ipv6_enabled = false
  }
  ssh_keys     = [hcloud_ssh_key.this.id]
  firewall_ids = [hcloud_firewall.this.id]

  user_data = templatefile("${path.module}/cloud-init.yml", { server_name = "My OA Server-${local.suffix}" })

  depends_on = [hcloud_firewall.this]
}

output "hcloud_server_ip" {
  value = hcloud_server.this.ipv4_address
}
