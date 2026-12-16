#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
MIRROR="${AEGIS_MIRROR:-http://deb.debian.org/debian/}"
lb clean || true
lb config \
  --mode debian --distribution bookworm --architectures amd64 --linux-flavours amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --apt-indices false --binary-images iso-hybrid \
  --debian-installer false \
  --security false \
  --firmware-chroot false --firmware-binary false \
  --iso-application "AEGIS Tactical OS" --iso-volume "AEGIS_5" \
  --iso-application "AEGIS Tactical OS" --iso-volume "AEGIS_5" \
  --bootappend-live "boot=live components quiet splash username=aegis hostname=aegis" \
  --mirror-bootstrap "$MIRROR" --mirror-chroot "$MIRROR" --mirror-binary "$MIRROR"
lb build 2>&1 | tee build.log
