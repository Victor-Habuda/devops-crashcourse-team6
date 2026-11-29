resource "cloudflare_zone" "main" {
  account = {
    id = var.cloudflare_account_id
  }
  name = var.domain
  type = "full"
}

resource "cloudflare_dns_record" "app" {
  zone_id = cloudflare_zone.main.id
  name    = "app.${var.domain}"
  type    = "A"
  content = google_compute_instance.server.network_interface[0].access_config[0].nat_ip
  proxied = true
  ttl     = 1
}

resource "cloudflare_dns_record" "monitoring" {
  for_each = toset(concat(local.monitoring_public_hosts, local.monitoring_protected_hosts))

  zone_id = cloudflare_zone.main.id
  name    = "${each.key}.${var.domain}"
  type    = "CNAME"
  content = "app.${var.domain}"
  proxied = true
  ttl     = 1
}

resource "namecheap_domain_records" "main" {
  domain      = var.domain
  mode        = "OVERWRITE"
  nameservers = cloudflare_zone.main.name_servers
}
