variable "dynatrace_env_url" {
  description = "URL du tenant Dynatrace (ex: https://xxx.live.dynatrace.com)"
  type        = string
}

variable "dynatrace_api_token" {
  description = "Token API Dynatrace avec droits entities.read + settings.write"
  type        = string
  sensitive   = true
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
