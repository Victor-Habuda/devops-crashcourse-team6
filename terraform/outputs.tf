output "server_ip" {
  description = "Static public IP of the VM"
  value       = google_compute_address.server.address
  sensitive   = true
}

output "cloudflare_name_servers" {
  description = "Cloudflare name servers assigned to the zone"
  value       = cloudflare_zone.main.name_servers
}
