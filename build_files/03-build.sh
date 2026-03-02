#!/usr/bin/env sh
set -euxo pipefail

# Build the package and install dependencies
sudo -u builduser -- bash -c '
cd /tmp/build
makepkg -s --noconfirm
'