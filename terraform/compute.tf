resource "google_compute_instance" "server" {
  name         = "team6-instance"
  machine_type = var.machine_type
  tags         = ["web"]

  boot_disk {
    initialize_params {
      image = var.boot_image
      size  = var.boot_disk_size_gb
    }
  }

  network_interface {
    network = local.network
    access_config {
      nat_ip = google_compute_address.server.address
    }
  }

  metadata = {
    ssh-keys = join("\n", [
      "admin:${trimspace(file("${path.module}/ssh/admin.pub"))}",
      "deployer:${trimspace(file("${path.module}/ssh/deployer.pub"))}",
    ])
    block-project-ssh-keys = "true"
  }
}
