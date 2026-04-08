# Résolution des entity IDs à partir des noms de hosts

ephemeral "vault_kv_secret_v2" "dt_token" {
  mount = var.vault_mount
  name = var.vault_dynatrace_path
}
data "dynatrace_entities" "hosts" {
  for_each = toset(var.hosts)

  type            = "HOST"
  entity_selector = "type(HOST),entityName.equals(\"${each.value}\")"
}

locals {
  # Aplatir : { nom_host => entity_id }
  resolved = {
    for name, result in data.dynatrace_entities.hosts :
    name => try(result.entities[0].entity_id, null)
    if try(result.entities[0].entity_id, null) != null
  }

  # Hosts non résolus (nom introuvable dans Dynatrace)
  unresolved = [
    for name in var.hosts : name
    if !contains(keys(local.resolved), name)
  ]
}

# Désactivation du monitoring host par host (dry_run = skip)
resource "dynatrace_host_monitoring" "decommission" {
  for_each = var.dry_run ? {} : local.resolved

  host_id        = each.value
  enabled        = false
  auto_injection = false
}

output "targeted_hosts" {
  description = "Hosts résolus et ciblés pour décommissionnement"
  value       = local.resolved
}

output "unresolved_hosts" {
  description = "Noms de hosts non trouvés dans Dynatrace"
  value       = local.unresolved
}
