# aboxes

Personal [abox](https://github.com/sandialabs/abox) configurations. Each branch
holds one pre-configured abox instance: `cd` into a checkout and run `abox up` to
create and provision it, like `docker compose up`.

## Layout

This `main` branch is a blank-slate scaffold to serve as an example:

```
abox.yaml                  # instance config (cpus, memory, base image, provisioning)
scripts/
  00-abox-setup.sh         # CA certs + proxy setup (needed by every config)
  01-apply-overlay.sh      # copies overlay/ into the VM filesystem
overlay/                   # files dropped into the VM root (overlay/etc/... -> /etc/...)
```

The configurations to actually use are found in this repo's branches.

## Launching a configuration

```bash
# pick the configuration branch
git checkout claude
# OPTIONAL: check abox.yaml and modify resources according to machine
# launch the abox
abox up
```

## Creating a new configuration

```bash
git checkout main
git checkout -b my-config
# edit abox.yaml, add scripts/, drop files in overlay/
abox up
```

The network is unrestricted during provisioning, then locked to `allowlist` in
`abox.yaml` at runtime. Add the domains your workload needs.
