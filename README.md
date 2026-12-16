# Browser base images

Linux amd64 and arm64 builds of Ubuntu 24.04 with Python Playwright 1.48.0 and Chromium 130.0.6723.31. The agent target adds local observation clients and runs as ubuntu. The Kairo tag provides the shared Python and browser layers for multi-stage COPY. There is no website, task, solution or grader in these images.

```sh
docker pull ghcr.io/iamlv/vista-v332-runtime:20261207
docker pull ghcr.io/iamlv/vista-v332-agent-base:20261207
docker pull ghcr.io/iamlv/kairo-opencode-reference:1.0.0
```

Build locally with `docker build --target runtime -t ghcr.io/iamlv/vista-v332-runtime:20261207 .`, tag the same runtime as `ghcr.io/iamlv/kairo-opencode-reference:1.0.0`, and build the agent with `docker build --target agent -t ghcr.io/iamlv/vista-v332-agent-base:20261207 .`.

## Install shared images

Run `sh install.sh` on macOS/Linux or `./install.ps1` in PowerShell. Both scripts pull all three images and add legacy local tags for older task packages. Windows requires Docker Desktop in Linux containers mode.

## Offline installation

The [browser-20261216 release](https://github.com/iamLV/vista-harbor-images/releases/tag/browser-20261216) includes shared images for each supported architecture. Choose `browser-linux-amd64.tar.gz` for Intel/AMD machines or `browser-linux-arm64.tar.gz` for ARM machines. Verify the archive against `SHA256SUMS`, then import it.

```sh
docker load -i browser-linux-amd64.tar.gz
```

Each archive contains all three images with both GHCR names and legacy local names. Image downloads require network access during setup. Task evaluation can then use the cached images offline.

The browser version and generic dependencies are pinned to the supplied build specification. These are rebuilt compatible images. No byte-identical claim is made about the unavailable original image layers.
