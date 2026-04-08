variable "dynatrace_env_url" {
  description = "URL du tenant Dynatrace (ex: https://tenant.live.dynatrace.com)"
  type        = string

  validation {
    condition = can(regex("^https://.*\\.live\\.dynatrace\\.com", var.dynatrace_env_url))
    error_message = "L'URL doit être un tenant Dynatrace valide (https://*.live.dynatrace.com)."
  }
}

variable "vault_address" {
  description = "Adresse du serveur Vault"
  type        = string
}

variable "vault_token" {
  description = "Token API Vault avec permission API"
  type        = string
  sensitive   = true

  validation {
    condition = can(regex("^hvs\\.", var.vault_token))
    error_message = "Le token doit être un token API Vault valide (commence par hvs.)."
  }
}

variable "vault_mount" {
  description = "Secret engine dans le Vault"
  type        = string
}

variable "vault_dynatrace_path" {
  description = "Chemin de token API dans le Vault"
  type        = string
}

variable "vault_dynatrace_token" {
  description = "Nom du Token dans le Vault"
  type        = string
  default     = "token_terraform"
}


variable "config_file" {
  description = "Chemin vers le fichier YAML de configuration du décommissionnement"
  type        = string
  default     = "config/decommission.yaml"
}

variable "dry_run" {
  description = "Si true, affiche uniquement les hosts ciblés sans appliquer les changements"
  type        = bool
  default     = true
}
# Utilisation du token Dynatrace en variable globale
#variable "dynatrace_api_token" {
#  description = "Token API Dynatrace avec permissions de configuration"
#  type        = string
#  sensitive   = true
#
#  validation {
#    condition = can(regex("^dt0c01\\.", var.dynatrace_api_token))
#    error_message = "Le token doit être un token API Dynatrace valide (commence par dt0c01.)."
#  }
#}
