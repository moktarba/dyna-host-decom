# ─── MODE 1 : Par nom ────────────────────────────────────────────────────────

output "by_name_targeted" {
  description = "Hosts résolus et ciblés via MODE 1 (par nom exact)"
  value       = local.by_name_enabled ? module.decommission_by_name[0].targeted_hosts : {}
}

output "by_name_unresolved" {
  description = "Noms de hosts introuvables dans Dynatrace (MODE 1)"
  value       = local.by_name_enabled ? module.decommission_by_name[0].unresolved_hosts : []
}

# ─── MODE 2 : Par management zone ────────────────────────────────────────────

output "by_mz_targeted" {
  description = "Hosts ciblés via MODE 2 (par management zone)"
  value       = local.by_mz_enabled ? module.decommission_by_mz[0].targeted_hosts : {}
}

# ─── MODE 3 : Par tag ─────────────────────────────────────────────────────────

output "by_tag_targeted" {
  description = "Hosts ciblés via MODE 3 (par tag)"
  value       = local.by_tag_enabled ? module.decommission_by_tag[0].targeted_hosts : {}
}

# ─── MODE 4 : Par environnement ───────────────────────────────────────────────

output "by_env_targeted" {
  description = "Hosts ciblés via MODE 4 (par type d'environnement)"
  value       = local.by_env_enabled ? module.decommission_by_env[0].targeted_hosts : {}
}

# ─── Synthèse globale ─────────────────────────────────────────────────────────

output "all_targeted_entity_ids" {
  description = "Liste dédupliquée de tous les entity IDs ciblés (tous modes confondus)"
  value       = local.all_targeted_entity_ids
}

output "total_targeted_count" {
  description = "Nombre total de hosts uniques ciblés (tous modes confondus, sans double-comptage)"
  value       = length(local.all_targeted_entity_ids)
}

output "dry_run_active" {
  description = "Indique si le mode simulation est actif (aucun changement appliqué si true)"
  value       = var.dry_run
}