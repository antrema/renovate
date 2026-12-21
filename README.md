# renovate
Renovate

Docker image of Renovate with the antrema CA certificates.

- Base image: `ghcr.io/renovatebot/renovate` (fixed tag in `Dockerfile`).
- Published image: `ghcr.io/antrema/renovate`. Push a Git tag equal to the
  Renovate version (for example `45.47.1`) to publish the image with this tag.
- Dependabot opens a pull request when a new Renovate version is out.
