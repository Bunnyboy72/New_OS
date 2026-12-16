# AEGIS Tactical OS (aegis-3.0)
Debian 13 (trixie) based live ISO with a full-screen HUD desktop layer (GTK3 + WebKit) over Openbox + Picom.

- `config/includes.chroot/` is copied over `/` in the ISO.
- `config/package-lists/` are the apt packages. `config/hooks/normal/` run inside the chroot at build time (`0100` setup, `0200` AEGIS identity).
- `usr/local/bin/aegis-hud` shows the HUD; `aegis-hudd` serves it plus a token-protected API on 127.0.0.1 with a fixed action whitelist.
- `tests/static-check.sh` runs before every cloud build. The ISO is built inside a `debian:trixie` container.

Push to `main` (or run the workflow manually) and download the ISO from the Releases page.
