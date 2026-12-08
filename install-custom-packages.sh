#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script as root inside Cubic's chroot terminal." >&2
  exit 1
fi

if [[ ! -r /etc/os-release ]] || ! grep -q '^ID=ubuntu$' /etc/os-release; then
  echo "This starter script expects an Ubuntu-based Cubic chroot." >&2
  exit 1
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
package_file="${script_dir}/packages.txt"

if [[ ! -r "${package_file}" ]]; then
  echo "Package list not found: ${package_file}" >&2
  exit 1
fi

mapfile -t packages < <(grep -Ev '^[[:space:]]*(#|$)' "${package_file}")

if [[ "${#packages[@]}" -eq 0 ]]; then
  echo "No packages are listed in ${package_file}." >&2
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends "${packages[@]}"
