locals {
  network = "default"

  monitoring_public_hosts    = ["grafana"]
  monitoring_protected_hosts = ["prometheus", "alertmanager", "cadvisor", "node-exporter", "blackbox", "postgres-exporter"]
}
