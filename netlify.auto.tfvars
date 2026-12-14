# Netlify team that owns the sites below.
netlify_team_slug = "ash-c"

# One entry per existing Netlify site, keyed by site name. Sites themselves are
# created in the Netlify UI; build settings live in each repo's netlify.toml.
netlify_sites = {
  # Hosts the portfolio repository (ashcrockett.netlify.app).
  "ashcrockett" = {
    # No custom domain yet. Setting custom_domain makes Terraform manage the
    # site's custom domain and domain_aliases.
    #
    # Non-secret env vars only (terraform.tfstate is public). NODE_VERSION is
    # set in netlify.toml, not here.
    env_vars = {}
  }
  # Hosts the mahere repository's main branch (dev environment).
  "mahere-dev" = {
    # Non-secret env vars only (terraform.tfstate is public).
    env_vars = {
      MAHERE_ENV           = { value = "development" }
      PUBLIC_APP_URL       = { value = "https://mahere-dev.netlify.app" }
      VITE_POSTHOG_KEY     = { value = "<dev project token>", context = "all" }
      VITE_POSTHOG_ENABLED = { value = "true", context = "production" }
      POSTHOG_PROJECT_ID   = { value = "<dev project id>", context = "production" }
    }
  }
  # Hosts the mahere repository's release/prod branch (production).
  "mahere-prod" = {
    # Non-secret env vars only (terraform.tfstate is public).
    env_vars = {
      MAHERE_ENV           = { value = "production" }
      PUBLIC_APP_URL       = { value = "https://mahere-prod.netlify.app" }
      VITE_POSTHOG_KEY     = { value = "<prod project token>", context = "all" }
      VITE_POSTHOG_ENABLED = { value = "true", context = "production" }
      POSTHOG_PROJECT_ID   = { value = "<prod project id>", context = "production" }
    }
  }
}
