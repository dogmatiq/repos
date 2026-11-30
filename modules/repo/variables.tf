variable "name" {
  description = "The repository name"
  type        = string
  nullable    = false
}

variable "description" {
  description = "The repository description"
  type        = string
  nullable    = false
}

variable "private" {
  description = "Indicates whether the repository is hidden from the public"
  type        = bool
  default     = false
  nullable    = false
}

variable "archive_status" {
  description = "Indicates whether the repository is archived"
  type        = string
  default     = "unarchived"
  nullable    = false

  validation {
    condition     = contains(["unarchived", "archiving", "archived"], var.archive_status)
    error_message = "The archive status must be one of 'unarchived', 'archiving', or 'archived'."
  }
}

variable "languages" {
  description = "The languages used within the repository"
  type        = list(string)
  nullable    = false
}

variable "template" {
  description = "Override the template repository, otherwise it is determined based on the specified language"
  type        = string
  default     = "(default)" # sentinel used to detect absence of attribute
  nullable    = true
}


variable "workflow" {
  description = "Override the GitHub Actions workflow, otherwise it is determined based on the specified language"
  type = object({
    name = optional(string),

    # The permissions that the workflow gets, such as { id_token = "write" },
    # which publishing to npm requires. Each key is GitHub's name for a
    # permission, with underscores in place of hyphens, and each value is
    # "read" or "write".
    #
    # With an empty map, the workflow gets GitHub's default permissions.
    # Otherwise it gets those in the map, and may read the repository.
    permissions = optional(map(string), {})
  })
  default  = {}
  nullable = true
}

variable "publish_releases" {
  description = "Override whether to publish a GitHub release for each tag, otherwise releases are published for any public repository that has a workflow"
  type        = bool
  default     = null
  nullable    = true
}

variable "copyright" {
  description = "Information about the copyright notice to include in the LICENSE file"
  type = object({
    since   = string,
    until   = optional(string),
    holders = optional(list(string), [])
  })
  nullable = false
}

locals {
  unarchived       = var.archive_status == "unarchived"
  primary_language = length(var.languages) == 0 ? null : var.languages[0]
  template         = var.template == "(default)" ? local.primary_language : var.template

  has_workflow = local.unarchived && var.workflow != null
  workflow = {
    name        = local.has_workflow ? coalesce(var.workflow.name, "ci") : ""
    permissions = local.has_workflow ? var.workflow.permissions : {}
  }

  enable_branch_protection     = local.unarchived && local.has_workflow && !var.private # not supported by private repos on free-tier
  enable_dependabot            = local.unarchived && length(var.languages) != 0
  enable_dependabot_auto_merge = local.unarchived && local.enable_dependabot && github_repository.this.allow_auto_merge
  enable_codecov               = local.unarchived && contains(var.languages, "go") && !var.private # not supported by private repos on free-tier
  enable_apm                   = local.unarchived && length(var.languages) != 0

  # By default, publish releases for any public repo that has a build process.
  #
  # Releases are announced in Slack, so private repos don't publish them unless
  # explicitly overridden.
  publish_releases_by_default = local.has_workflow && !var.private
  publish_releases = (
    local.unarchived &&
    coalesce(var.publish_releases, local.publish_releases_by_default)
  )
}
