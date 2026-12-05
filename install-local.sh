#!/usr/bin/env bash
set -euo pipefail
src="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
id=io.github.valentinouk.picframe
base="$HOME/.config/omarchy/plugins"
dest="$base/$id"
upgrade=0
if [[ ${1:-} == --upgrade ]]; then upgrade=1; shift; fi
if (( $# )); then echo 'Usage: bash install-local.sh [--upgrade]' >&2; exit 2; fi
if [[ -L "$dest" || ( -e "$dest" && ! -d "$dest" ) ]]; then echo 'Unexpected destination; refusing to overwrite.' >&2; exit 1; fi
if [[ -d "$dest" && $upgrade == 0 ]]; then echo 'Already installed. Use --upgrade to back up and replace the plugin.' >&2; exit 1; fi
command -v omarchy >/dev/null
command -v omarchy-shell >/dev/null
# The bar placement is a shell setting, independent of the desktop photo.
section=""
if [[ -t 0 ]]; then
  printf '\nPicFrame: Symbol in der oberen Leiste / Top bar icon\n'
  printf '  1) Links / Left\n  2) Mitte links / Centre left\n  3) Mitte rechts / Centre right\n  4) Rechts / Right\n  5) Standardposition / Default position\n'
  while true; do
    read -r -p 'Position [1-5, Enter=5]: ' choice || choice=5
    case "$choice" in
      1) section=left; break ;;
      2) section=centerBegin; break ;;
      3) section=centerEnd; break ;;
      4) section=right; break ;;
      5|'') break ;;
      *) printf 'Bitte 1–5 eingeben / Please enter 1–5.\n' ;;
    esac
  done
fi
mkdir -p -- "$base"
omarchy plugin validate "$src"
stage=$(mktemp -d "$HOME/.config/omarchy/.picframe-install.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT
for name in manifest.json Service.qml BarWidget.qml DesktopFrame.qml SettingsWindow.qml Model.js sample.svg README.md LICENSE; do
  cp -- "$src/$name" "$stage/$name"
done
if [[ -d "$dest" ]]; then
  backup=$(mktemp -d "$HOME/PicFrame-Backup-XXXXXX")
  # Refuse to replace a different plugin or an unknown manifest.
  python3 - "$dest/manifest.json" <<'PY'
import json,sys
with open(sys.argv[1]) as f: m=json.load(f)
if m.get('id')!='io.github.valentinouk.picframe': raise SystemExit('Unexpected plugin ID')
PY
  omarchy plugin disable "$id"
  if [[ -f "$HOME/.config/omarchy/picframe.json" ]]; then
    cp -p -- "$HOME/.config/omarchy/picframe.json" "$backup/picframe.json"
  fi
  mv -- "$dest" "$backup/plugin"
  printf 'Previous version / Vorherige Version: %s\n' "$backup"
fi
mv -T --no-clobber -- "$stage" "$dest"
if [[ -d "$stage" ]]; then echo 'Destination already exists; no files overwritten.' >&2; exit 1; fi
trap - EXIT
omarchy-shell shell rescanPlugins
omarchy plugin enable "$id"
if [[ -n "$section" ]]; then
  if ! omarchy bar move "$id" --section "$section" --index 999; then
    if [[ "$section" == centerBegin || "$section" == centerEnd ]]; then
      printf 'Trying the older centre layout / Versuche die ältere mittlere Position.\n'
      omarchy bar move "$id" --section center --index 999 || printf 'Bar placement failed; open settings using the command below.\n' >&2
    else
      printf 'Bar placement failed; open settings using the command below.\n' >&2
    fi
  fi
fi
printf '\nPicFrame installed / installiert.\nSettings / Einstellungen: omarchy-shell %s settings\n' "$id"
