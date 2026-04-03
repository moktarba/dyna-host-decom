# Résolution des hosts par type d'environnement (via tag normalisé)
data "dynatrace_entities" "hosts_by_env" {
  for_each = {
    for e in var.environments : e.name => e
  }

  type = "HOST"
  entity_selector = each.value.tag_value != null ? (
    "type(HOST),tag(\"${each.value.tag_key}:${each.value.tag_value}\")"
  ) : (
    "type(HOST),tag(\"${each.value.tag_key}\")"
  )
}

locals {
  resolved = {
    for pair in flatten([
      for env_name, result in data.dynatrace_entities.hosts_by_env : [
        for entity in try(result.entities, []) : {
          key         = "${env_name}::${entity.entity_id}"
          entity_id   = entity.entity_id
          environment = env_name
          name        = try(entity.display_name, entity.entity_id)
        }
      ]
    ]) : pair.key => pair
  }
}

resource "dynatrace_host_monitoring" "decommission" {
  for_each = var.dry_run ? {} : local.resolved

  host_id        = each.value.entity_id
  enabled        = false
  auto_injection = false
}

output "targeted_hosts" {
  description = "Hosts ciblés par environnement"
  value = {
    for k, v in local.resolved : k => {
      entity_id   = v.entity_id
      name        = v.name
      environment = v.environment
    }
  }
}
