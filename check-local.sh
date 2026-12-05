#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
omarchy plugin validate "$PWD"
if command -v qmllint >/dev/null; then
  lint=$(command -v qmllint)
elif [[ -x /usr/lib/qt6/bin/qmllint ]]; then
  lint=/usr/lib/qt6/bin/qmllint
else
  echo 'qmllint not found (Arch package: qt6-declarative)' >&2
  exit 1
fi
shell_dir="${OMARCHY_PATH:-/usr/share/omarchy}/shell"
if [[ ! -d "$shell_dir/Commons" ]]; then
  echo "Omarchy shell directory not found: $shell_dir/Commons" >&2
  exit 1
fi
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
# Quickshell exposes the shell root as the virtual qs namespace at runtime.
ln -s -- "$shell_dir" "$tmp/qs"
"$lint" -I "$shell_dir" -I "$tmp" ./*.qml
