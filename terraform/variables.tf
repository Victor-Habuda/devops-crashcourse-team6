variable "cloudflare_api_token" {
  description = "Cloudflare API token"
  type        = string
  sensitive   = true
}

variable "cloudflare_account_id" {
  description = "Cloudflare account ID the zone is created in"
  type        = string
}

variable "domain" {
  description = "Domain to manage in Cloudflare"
  type        = string
}

variable "namecheap_username" {
  description = "Namecheap account username"
  type        = string
}

variable "namecheap_api_key" {
  description = "Namecheap API key"
  type        = string
  sensitive   = true
}

variable "namecheap_client_ip" {
  description = "Public IP of the machine running Terraform"
  type        = string
}

variable "monitoring_access_emails" {
  description = "Emails allowed through Cloudflare Access to the protected monitoring hosts"
  type        = list(string)
  sensitive   = true
}

variable "gcp_project" {
  description = "GCP project ID"
  type        = string
  default     = "devops-crashcourse-team6"
}

variable "gcp_region" {
  description = "GCP region for regional resources (static IP)"
  type        = string
  default     = "europe-central2"
}

variable "gcp_zone" {
  description = "GCP zone for the VM"
  type        = string
  default     = "europe-central2-a"
}

variable "machine_type" {
  description = "GCE machine type of the VM"
  type        = string
  default     = "e2-medium"
}

variable "boot_image" {
  description = "Boot disk image of the VM"
  type        = string
  default     = "almalinux-cloud/almalinux-10"
}

variable "boot_disk_size_gb" {
  description = "Boot disk size of the VM in GB"
  type        = number
  default     = 20
}
