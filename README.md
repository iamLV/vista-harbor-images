# Browser base images

Linux amd64 and arm64 builds of Ubuntu 24.04 with Python Playwright 1.48.0 and Chromium 130.0.6723.31. The agent target adds local observation clients and runs as ubuntu. The Kairo tag provides the shared Python and browser layers for multi-stage COPY. There is no website, task, solution or grader in these images.

```sh
docker pull ghcr.io/iamlv/vista-v332-runtime:20261207
docker pull ghcr.io/iamlv/vista-v332-agent-base:20261207
docker pull ghcr.io/iamlv/kairo-opencode-reference:1.0.0
```

Build locally with `docker build --target runtime -t ghcr.io/iamlv/vista-v332-runtime:20261207 .`, tag the same runtime as `ghcr.io/iamlv/kairo-opencode-reference:1.0.0`, and build the agent with `docker build --target agent -t ghcr.io/iamlv/vista-v332-agent-base:20261207 .`.
