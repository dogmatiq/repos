module "repo_proclaim" {
  source      = "./modules/repo"
  name        = "proclaim"
  description = "A Kubernetes controller and CRD that publishes DNS-SD records."
  languages   = ["go"]

  copyright = {
    since = 2022
  }
}

module "repo_postgres_crd_controller" {
  source      = "./modules/repo"
  name        = "postgres-crd-controller"
  description = "A Kubernetes controller and CRD that manages PostgreSQL databases."
  languages   = ["go"]
  private     = true

  copyright = {
    since = 2026
  }
}

module "repo_dotgithub" {
  source      = "./modules/repo"
  name        = ".github"
  description = "Dogmatiq community health files."

  languages = []
  workflow  = null

  copyright = {
    since = 2019
  }
}

module "repo_agent_config" {
  source      = "./modules/repo"
  name        = "agent-config"
  description = "AI agent skills and configuration for Dogmatiq projects, packaged for APM."

  languages        = []
  workflow         = null
  publish_releases = true # there is no build process, but each tag is a release

  copyright = {
    since = 2026
  }
}

module "repo_infra" {
  source      = "./modules/repo"
  name        = "infra"
  description = "Terraform configuration for Dogmatiq infrastructure."
  private     = true

  languages = []
  workflow  = null

  copyright = {
    since = 2026
  }
}
