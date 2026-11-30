resource "cloudflare_zero_trust_access_identity_provider" "otp" {
  account_id = var.cloudflare_account_id
  name       = "One-time PIN"
  type       = "onetimepin"
  config     = {}
}

resource "cloudflare_zero_trust_access_policy" "monitoring_team" {
  account_id = var.cloudflare_account_id
  name       = "Monitoring team"
  decision   = "allow"
  include = [
    for e in var.monitoring_access_emails : { email = { email = e } }
  ]
}

resource "cloudflare_zero_trust_access_application" "monitoring" {
  account_id       = var.cloudflare_account_id
  name             = "Monitoring"
  type             = "self_hosted"
  session_duration = "24h"

  allowed_idps              = [cloudflare_zero_trust_access_identity_provider.otp.id]
  auto_redirect_to_identity = true

  destinations = [
    for h in local.monitoring_protected_hosts : { type = "public", uri = "${h}.${var.domain}" }
  ]

  policies = [
    { id = cloudflare_zero_trust_access_policy.monitoring_team.id, precedence = 1 },
  ]
}

resource "cloudflare_zero_trust_organization" "main" {
  account_id  = var.cloudflare_account_id
  name        = "devops-crashcourse-team6"
  auth_domain = "devops-crashcourse-team6.cloudflareaccess.com"
}
