#!/usr/bin/env bash
# Fast pre-build checks: required files, shell syntax, Python syntax, CRLF warnings.
set -u
cd "$(dirname "$0")/.."
fail=0
err() { echo "FAIL: $*"; fail=1; }
BIN=config/includes.chroot/usr/local/bin
for f in build.sh tests/static-check.sh config/hooks/normal/0100-aegis-setup.hook.chroot \
         $BIN/aegis-firewall $BIN/aegis-lockdown; do
  [ -f "$f" ] || { err "missing $f"; continue; }
  bash -n "$f" || err "bash syntax error in $f"
done
for f in $BIN/aegis-hud $BIN/aegis-hudd; do
  [ -f "$f" ] || { err "missing $f"; continue; }
  python3 -c "import ast,sys; ast.parse(open(sys.argv[1]).read())" "$f" || err "python syntax error in $f"
done
for f in config/package-lists/aegis-base.list.chroot config/includes.chroot/usr/share/aegis/hud/index.html \
         config/includes.chroot/etc/sudoers.d/aegis config/includes.chroot/etc/lightdm/lightdm.conf.d/50-aegis.conf; do
  [ -s "$f" ] || err "missing or empty $f"
done
if grep -rIl $'\r' --exclude-dir=.git . >/dev/null 2>&1; then echo "WARN: CRLF line endings found (the workflow converts them)"; fi
[ "$fail" -eq 0 ] && echo "static-check OK"
exit "$fail"
