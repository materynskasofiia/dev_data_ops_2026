# Multi-stage build: Sample App

Dependency graph visualizer (Dash, port 8050), based on the lecturer's [sample-app](https://github.com/elisska/devops-helpers/tree/main/sample-app).

**Image:** [sofiiamaterynska/dev-data-ops:multi-stage](https://hub.docker.com/r/sofiiamaterynska/dev-data-ops/tags?name=multi-stage)

## Build & run

```bash
docker buildx build --platform linux/amd64,linux/arm64 \
  -t sofiiamaterynska/dev-data-ops:multi-stage --push .
docker run -d -p 8050:8050 sofiiamaterynska/dev-data-ops:multi-stage
```

Open http://localhost:8050

## How it works

1. **builder** (`python:3.14`): installs dependencies into a virtual env.
2. **runtime** (`python:3.14-slim`): copies only the virtual env and the app; runs as a non-root user.

## Size comparison

| Image | Content size |
|---|---|
| [Single-stage `dockerfile-method`](https://hub.docker.com/r/sofiiamaterynska/dev-data-ops/tags?name=dockerfile-method) (`python:3.14-slim`) | 228 MB |
| [Multi-stage `multi-stage`](https://hub.docker.com/r/sofiiamaterynska/dev-data-ops/tags?name=multi-stage) (`python:3.14` → `python:3.14-slim`) | 170 MB |

Both use the same slim base, so the ~25% saving comes from leaving the build stage behind: no pip cache and only the files the app needs (the single-stage image copied the whole folder).

**Why the gain is modest for Python:** Python is interpreted, so the final image still needs the interpreter and every installed package, which make up most of its size. These packages also install from prebuilt wheels, so the builder stage has almost no compilers or build artifacts to leave behind. Multi-stage builds pay off much more for compiled languages (e.g. Go, Java), where the final image needs only the compiled binary or a runtime.
