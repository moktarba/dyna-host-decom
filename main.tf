
ephemeral "vault_kv_secret_v2" "dt_token" {
  mount = var.vault_mount
  name = var.vault_dynatrace_path
}

locals {
  config = yamldecode(file(var.config_file)).decommission

  # MODE 1 — Par nom de host
  by_name_enabled = try(local.config.by_name.enabled, false)
  by_name_hosts   = try(local.config.by_name.hosts, [])

  # MODE 2 — Par management zone
  by_mz_enabled = try(local.config.by_mz.enabled, false)
  by_mz_list    = try(local.config.by_mz.management_zones, [])

  # MODE 3 — Par tag
  by_tag_enabled = try(local.config.by_tag.enabled, false)
  by_tag_list    = try(local.config.by_tag.tags, [])

  # MODE 4 — Par environnement
  by_env_enabled = try(local.config.by_env.enabled, false)
  by_env_list    = try(local.config.by_env.environments, [])

  # ─── Déduplication cross-modes ───────────────────────────────────────────────
  # Collecte tous les entity IDs ciblés par les modes activés, puis déduplique.
  # Utile pour estimer l'impact réel sans double-comptage (un host peut
  # correspondre à plusieurs modes simultanément).
  _ids_by_name = local.by_name_enabled ? values(module.decommission_by_name[0].targeted_hosts) : []
  _ids_by_mz   = local.by_mz_enabled ? [for v in values(module.decommission_by_mz[0].targeted_hosts) : v.entity_id] : []
  _ids_by_tag  = local.by_tag_enabled ? [for v in values(module.decommission_by_tag[0].targeted_hosts) : v.entity_id] : []
  _ids_by_env  = local.by_env_enabled ? [for v in values(module.decommission_by_env[0].targeted_hosts) : v.entity_id] : []

  all_targeted_entity_ids = distinct(concat(
    local._ids_by_name,
    local._ids_by_mz,
    local._ids_by_tag,
    local._ids_by_env,
  ))
}

# ─── MODE 1 : Par nom ────────────────────────────────────────────────────────

module "decommission_by_name" {
  source  = "./modules/by_name"
  count   = local.by_name_enabled ? 1 : 0
  hosts   = local.by_name_hosts
  dry_run = var.dry_run
}

# ─── MODE 2 : Par management zone ────────────────────────────────────────────

module "decommission_by_mz" {
  source            = "./modules/by_mz"
  count             = local.by_mz_enabled ? 1 : 0
  management_zones  = local.by_mz_list
  dry_run           = var.dry_run
}

# ─── MODE 3 : Par tag ─────────────────────────────────────────────────────────

module "decommission_by_tag" {
  source  = "./modules/by_tag"
  count   = local.by_tag_enabled ? 1 : 0
  tags    = local.by_tag_list
  dry_run = var.dry_run
}

# ─── MODE 4 : Par environnement ───────────────────────────────────────────────

module "decommission_by_env" {
  source       = "./modules/by_env"
  count        = local.by_env_enabled ? 1 : 0
  environments = local.by_env_list
  dry_run      = var.dry_run
}
