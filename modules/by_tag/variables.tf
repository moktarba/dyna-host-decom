variable "tags" {
  description = "Liste des tags (key + value optionnelle) ciblant les hosts à décommissionner"
  type = list(object({
    key   = string
    value = optional(string)
  }))
}

variable "dry_run" {
  type    = bool
  default = true
}
