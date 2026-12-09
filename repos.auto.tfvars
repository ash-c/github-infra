# One entry per repository. Adding a repo here (and merging the PR) creates it on GitHub.
# Removing an entry is blocked by prevent_destroy; see README.md ("Retiring a repository").
repos = {
  "portfolio" = {
    description = "Portfolio website for Ash Crockett, full-stack software engineer in Taranaki, NZ."
    branch_protection = {
      # The e2e matrix jobs need e2e-build and are skipped (treated as passing) if it fails.
      required_checks = [
        "build-and-test",
        "e2e-build",
        "e2e (chromium)",
        "e2e (firefox)",
        "e2e (webkit)",
        "e2e (mobile-chromium)",
      ]
    }
  }

  "github-infra" = {
    description = "Infrastructure covering my GitHub repositories."
    branch_protection = {
      required_checks = ["plan"]
      # CI commits terraform.tfstate straight to main with the owner's token.
      enforce_admins = false
    }
  }

  "home-repo" = {
    description = "Personal agent home: shared instructions, skills, and docs."
    visibility  = "public"
  }

  "mahere" = {
    description = "Mahere: a task tracker for solo devs, with an API, MCP server, and webhooks."
    topics      = ["task-tracker", "kanban", "netlify", "react", "typescript"]
    branch_protection = {
      required_checks = ["check"]
    }
  }

  "latlng" = {
    default_branch = "master"
    archived       = true
  }

  "pirategame" = {
    description    = "Repo for final student project."
    default_branch = "master"
    archived       = true
  }
}
