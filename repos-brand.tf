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

  workflow = {
    permissions = { id_token = "write" } # publishes to npm
  }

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
