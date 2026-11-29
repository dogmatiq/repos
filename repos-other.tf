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

module "repo_branding" {
  source      = "./modules/repo"
  name        = "branding"
  description = "Dogmatiq logos, brand guidelines and other brand assets."
  private     = true

  languages = []
  workflow  = null

  copyright = {
    since = 2026
  }
}

module "repo_design_system" {
  source      = "./modules/repo"
  name        = "design-system"
  description = "Design tokens and React components for Dogmatiq's web interfaces."
  template    = null
  languages   = ["js"]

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

module "repo_website" {
  source      = "./modules/repo"
  name        = "website"
  description = "The source of the Dogmatiq website."
  private     = true

  languages = []

  copyright = {
    since = 2019
  }
}
