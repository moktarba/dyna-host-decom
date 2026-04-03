# Copier ce fichier en terraform.tfvars et renseigner les valeurs réelles.
# terraform.tfvars est exclu du git (.gitignore) pour protéger le token.

dynatrace_env_url   = "https://xxxxxxxx.live.dynatrace.com"
dynatrace_api_token = "dt0c01.XXXXXXXXXXXXXXXX.XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"

# Chemin vers le fichier de configuration (valeur par défaut)
config_file = "config/decommission.yaml"

# true  = simulation : affiche les hosts ciblés sans appliquer de changement
# false = applique le décommissionnement (monitoring OFF + auto-injection OFF)
dry_run = true