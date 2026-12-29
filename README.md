# renovate
Renovate

Docker image of Renovate with the antrema CA certificates.

- Base image: `ghcr.io/renovatebot/renovate` (fixed tag in `Dockerfile`).
- Published image: `ghcr.io/antrema/renovate`. Push a Git tag equal to the
  Renovate version (for example `45.47.1`) to publish the image with this tag.
- `chart-values-merge`: merges the changes of the default values of a Helm chart
  into a values file. Renovate runs it when it updates the chart. See below.
- Dependabot opens a pull request when a new Renovate version is out.

## chart-values-merge

```sh
chart-values-merge <file> <repository URL> <chart> <old version> <new version> [--ignore-image-tag]
```

- The file must be a full copy of the default values of the old version, with
  our own settings. Do not use it on a file with only our own settings.
- `--ignore-image-tag`: ignore the default `image.tag`. Use it when the file
  sets a custom image.
- On a conflict, the script shows the lines and the file does not change.
