variable "hosts" {
  description = "Liste des noms de hosts à décommissionner (nom exact Dynatrace)"
  type        = list(string)
}

variable "dry_run" {
  type    = bool
  default = true
}
