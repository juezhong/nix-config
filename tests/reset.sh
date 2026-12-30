#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
set -euo pipefail
cd "$(dirname "$0")/.."
lab=$(mktemp -d)
trap '[[ -d "$lab" ]] && rm -rf -- "$lab"' EXIT
export lab
mkdir -p "$lab/nix/var/nix/db" "$lab/nix/store/.links"
touch "$lab/pkg"
ln -s /usr/lib/systemd/system/nix-daemon.socket "$lab/socket"
pacman() {
  case $1 in
    -Qq) if [[ -e $lab/pkg ]]; then echo nix; fi ;;
    -Qqo) echo nix ;;
    -Rp) return 0 ;;
    *) exit 90 ;;
  esac
}
systemctl() { [[ $1 != is-enabled ]]; }
sudo() {
  case "$*" in
    '/usr/bin/systemctl disable --now nix-daemon.socket') unlink "$lab/socket" ;;
    '/usr/bin/systemctl stop nix-daemon.service') touch "$lab/stopped" ;;
    '/usr/bin/pacman -R --noconfirm nix') [[ -f $lab/stopped ]] && unlink "$lab/pkg" ;;
    "/usr/bin/rmdir -- $lab/nix"*) rmdir -- "$3" ;;
    "/usr/bin/rm -r --one-file-system -- $lab/nix/var") rm -r -- "$lab/nix/var" ;;
    *) exit 91 ;;
  esac
}
export -f sudo systemctl pacman
sed -e 's/\$EUID != 0 \&\& -f \/etc\/arch-release/1 == 1/g' \
    -e 's@local link=.*@local link=$lab/socket@' \
    -e 's@/usr/bin/pacman -Q@pacman -Q@g;s@/usr/bin/pacman -Rp@pacman -Rp@g' \
    -e 's@/etc/nix@$lab/etc-nix@g;s@/usr/bin/nix@$lab/bin-nix@g' \
    -e 's@/nix\([/ ";]\)@$lab/nix\1@g' cleanup > "$lab/script"
run() { bash "$lab/script" --reset; }
if run <<< n; then exit 1; fi
touch "$lab/nix/store/existing"
if run <<< y; then exit 1; fi
test -L "$lab/socket" && test -f "$lab/pkg"
unlink "$lab/nix/store/existing"
run <<< y
[[ ! -e $lab/pkg && ! -L $lab/socket && ! -e $lab/nix ]]
run </dev/null
echo PASS
