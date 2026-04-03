variable "environments" {
  description = "Liste des environnements (nom + tag key:value) ciblant les hosts à décommissionner"
  type = list(object({
    name      = string
    tag_key   = string
    tag_value = optional(string)
  }))
}

variable "dry_run" {
  type    = bool
  default = true
}
