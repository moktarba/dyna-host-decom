variable "management_zones" {
  description = "Liste des noms de management zones dont les hosts sont à décommissionner"
  type        = list(string)
}

variable "dry_run" {
  type    = bool
  default = true
}
