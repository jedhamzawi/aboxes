# Claude abox

A personal [abox](https://github.com/sandialabs/abox) instance for running
[Claude Code](https://claude.ai/code) in an isolated VM. Run `abox up` from this
directory to create and provision it.

## Setup

```bash
abox up
```

## What's Installed

- Docker and docker-compose
- Node.js and npm
- Python 3 with venv/pip
- [uv](https://docs.astral.sh/uv/) (Python package/project manager)
- Go (latest release)
- Rust (via rustup)
- `build-essential`, `pkg-config`, `cmake`, and other build tooling
- git and gh CLI
- Claude Code (via the native installer)

`~/.local/bin` is added to `PATH` (where `uv`, `claude`, etc. install), and
`/usr/local/go/bin` is on `PATH` for Go.

## Network Access

The proxy allowlist is disabled during provisioning (full network), then enforced
afterward. Only `api.anthropic.com` and `platform.claude.com` are allowed at
runtime by default. Add domains as needed:

```bash
abox allowlist add claude github.com
abox allowlist add claude '*.githubusercontent.com'
```

## Usage

```bash
abox ssh claude
claude  # Start Claude Code
```
