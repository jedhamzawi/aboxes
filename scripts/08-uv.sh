#!/bin/bash
# Install uv (Python package/project manager) via Astral installer (as $ABOX_USER)
set -e

# Installs uv and uvx to ~/.local/bin; ~/.local/bin is added to PATH via the
# /etc/profile.d/local-bin.sh overlay (see scripts/01-apply-overlay.sh).
su - "$ABOX_USER" -c 'curl -LsSf https://astral.sh/uv/install.sh | env UV_NO_MODIFY_PATH=1 sh'
