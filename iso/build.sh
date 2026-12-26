#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
releng_profile="/usr/share/archiso/configs/releng"

if (( EUID != 0 )); then
  printf 'Run this script as root: sudo %s\n' "$0" >&2
  exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
  printf 'mkarchiso not found. Install Archiso with: pacman -S archiso\n' >&2
  exit 1
fi

if [[ ! -d "$releng_profile" ]]; then
  printf 'Archiso releng profile not found at %s\n' "$releng_profile" >&2
  exit 1
fi

work_root="$(mktemp -d "${TMPDIR:-/tmp}/veltos-archiso.XXXXXXXX")"
trap 'rm -rf -- "$work_root"' EXIT

profile="$work_root/profile"
mkdir -p "$profile" "$work_root/work"
cp -a "$releng_profile/." "$profile/"
cat "$repo_root/iso/packages.x86_64" >> "$profile/packages.x86_64"

sed -i \
  -e 's/^iso_name=.*/iso_name="veltos-inspired"/' \
  -e 's/^iso_application=.*/iso_application="VeltOS-inspired Arch Linux Live ISO"/' \
  "$profile/profiledef.sh"

output_dir="${OUTPUT_DIR:-$repo_root/out}"
mkdir -p "$output_dir"

mkarchiso -v -w "$work_root/work" -o "$output_dir" "$profile"
