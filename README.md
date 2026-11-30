<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://dogmatiq.io/res/img/dynamic/repo/repos/banner/dark.svg">
  <img alt="Dogmatiq repos" src="https://dogmatiq.io/res/img/dynamic/repo/repos/banner/light.svg" height="44">
</picture>

Terraform configuration for managing Dogmatiq Git repositories.

</div>

This repository contains a Terraform configuration that is responsible for
managing the lifetime and settings of the Git repositories within the Dogmatiq
organization.

**All repositories in the organization must be created by making a pull-request to
this repository.**

## Shared CI Makefile entry points

The Build job runs `make ci`. Extend the shared Makefile packages with `ci::`
recipes/prerequisites for repository-specific checks; generated caller workflows
remain managed by Terraform.

The Docker job sets up detected Go, mise and Node tools, builds the production
image with `make docker`, then invokes an optional `ci-docker::` Makefile hook.
The hook has an injected no-op double-colon default, so existing consumers need
no additional target. Extend it to run image integration/smoke tests without
building another copy of the image. Both steps receive the same `DOCKER_TAGS`:
`dev` for ordinary checks, or the `v*` tag for releases. Repositories using the
Docker package can resolve the image as `$(DOCKER_REPO):$(firstword $(DOCKER_TAGS))`.

Tagged releases keep the existing `make docker-push` path and registry login.
That path pushes rather than loading the image, so a hook that runs it locally
must pull the already-pushed image first.

Run the same hook locally after building the image:

```sh
make docker
make --eval='ci-docker::' ci-docker
```

## Publishing npm packages

A tag such as `v1.2.3` publishes the repository's npm package at that version,
unless `package.json` marks it as private. A pre-release, such as
`v1.2.3-rc.1`, is published under the `next` tag.

npm must be told to accept the publish. In the package's settings on npm, add a
[trusted publisher] for GitHub Actions with the organization `dogmatiq`, the
repository's name and the workflow filename `ci.yml`, and allow `npm publish`.
A package must exist on npm before it has settings.

<!-- references -->

[trusted publisher]: https://docs.npmjs.com/trusted-publishers
