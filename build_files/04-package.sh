#!/usr/bin/env sh
set -euxo pipefail

mkdir -p /out
ln -s /var /out/var # to make pacman happy
pacman -U /tmp/build/*.pkg.tar.zst --root /out --noconfirm
rm /out/var # but we don't wanna dist that