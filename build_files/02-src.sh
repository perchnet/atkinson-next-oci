#!/usr/bin/env bash
set -euxo pipefail

## Get source code in this file...

# Create a dedicated build user
useradd -m builduser
# Grant the builduser passwordless sudo access for necessary operations (like installing dependencies)
echo 'builduser ALL=(ALL) NOPASSWD: ALL' >> /etc/sudoers

sudo -u builduser -- bash -c '
mkdir /tmp/build
cd /tmp/build
cp /ctx/build/PKGBUILD .
'
