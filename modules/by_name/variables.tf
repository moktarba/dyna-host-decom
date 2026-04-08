variable "hosts" {
  description = "Liste des noms de hosts à décommissionner (nom exact Dynatrace)"
  type        = list(string)
}

variable "dry_run" {
  type    = bool
  default = true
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