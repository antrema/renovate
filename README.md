# renovate
Renovate

Docker image of Renovate with the antrema CA certificates.

- Base image: `ghcr.io/renovatebot/renovate` (fixed tag in `Dockerfile`).
- Published image: `ghcr.io/antrema/renovate`. Push a Git tag equal to the
  Renovate version (for example `45.47.1`) to publish the image with this tag.
- `kps-values-merge <old version> <new version>`: merges the changes of the
  `kube-prometheus-stack` default values into `values.yaml`. Renovate runs it
  when it updates the chart. On a conflict, the file does not change.
- Dependabot opens a pull request when a new Renovate version is out.
