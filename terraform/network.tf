resource "google_compute_address" "server" {
  name         = "team6-instance-ip"
  address_type = "EXTERNAL"
}

data "cloudflare_ip_ranges" "this" {}

resource "google_compute_firewall" "web_from_cloudflare" {
  name    = "allow-web-from-cloudflare"
  network = local.network

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = data.cloudflare_ip_ranges.this.ipv4_cidrs
  target_tags   = ["web"]
}
