# Résolution des hosts de chaque management zone
data "dynatrace_entities" "hosts_in_mz" {
  for_each = toset(var.management_zones)

  type            = "HOST"
  entity_selector = "type(HOST),mzName(\"${each.value}\")"
}

locals {
  # Aplatir : { "mz_name::entity_id" => entity_id }
  resolved = {
    for pair in flatten([
      for mz, result in data.dynatrace_entities.hosts_in_mz : [
        for entity in try(result.entities, []) : {
          key       = "${mz}::${entity.entity_id}"
          entity_id = entity.entity_id
          mz        = mz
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
  description = "Hosts ciblés par management zone"
  value = {
    for k, v in local.resolved : k => {
      entity_id = v.entity_id
      name      = v.name
      mz        = v.mz
    }
  }
}
