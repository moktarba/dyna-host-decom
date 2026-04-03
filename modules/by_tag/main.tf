# Résolution des hosts par tag (key seul ou key:value)
data "dynatrace_entities" "hosts_by_tag" {
  for_each = {
    for t in var.tags : (t.value != null ? "${t.key}:${t.value}" : t.key) => t
  }

  type = "HOST"
  entity_selector = each.value.value != null ? (
    "type(HOST),tag(\"${each.value.key}:${each.value.value}\")"
  ) : (
    "type(HOST),tag(\"${each.value.key}\")"
  )
}

locals {
  resolved = {
    for pair in flatten([
      for tag_key, result in data.dynatrace_entities.hosts_by_tag : [
        for entity in try(result.entities, []) : {
          key       = "${tag_key}::${entity.entity_id}"
          entity_id = entity.entity_id
          tag       = tag_key
          name      = try(entity.display_name, entity.entity_id)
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
  description = "Hosts ciblés par tag"
  value = {
    for k, v in local.resolved : k => {
      entity_id = v.entity_id
      name      = v.name
      tag       = v.tag
    }
  }
}
