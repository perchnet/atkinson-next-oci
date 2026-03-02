#!/usr/bin/env sh

set -euxo pipefail

# Set up the environment
pacman -Sy --noconfirm fakeroot sudo debugedit
