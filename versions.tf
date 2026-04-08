terraform {
  required_version = ">= 1.5"

  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.85.0"
    }
    vault = {
      version = "~> 5.6.0" 
    }
  }
}

provider "dynatrace" {
  dt_env_url   = var.dynatrace_env_url
  dt_api_token = ephemeral.vault_kv_secret_v2.dt_token.data[var.vault_dynatrace_token]
}

provider "vault"{
  address = var.vault_address
  token= var.vault_token
  skip_tls_verify=true
  skip_child_token=true
}

