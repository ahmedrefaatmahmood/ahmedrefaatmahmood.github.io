#!/usr/bin/env bash
# Copies this website to a UW Computer Sciences web space (~/public/html).
# Run it on a CS Linux machine each time the GitHub site changes:
#   curl -fsSL https://raw.githubusercontent.com/ahmedrefaatmahmood/ahmedrefaatmahmood.github.io/master/update-uw-site.sh | bash
# The files it replaces are saved first in ~/website-backups. Other files are left alone.
set -euo pipefail

main() {
  local repo="${SITE_REPO:-https://github.com/ahmedrefaatmahmood/ahmedrefaatmahmood.github.io.git}"
  local dest="${SITE_DEST:-$HOME/public/html}"
  local items=(index.html ahmed.jpg book-cover.jpg courses)
  local backup work item
  backup="$HOME/website-backups/$(date +%Y-%m-%d-%H%M%S)"

  [ -d "$dest" ] || { echo "No folder $dest. Run this on a CS Linux machine." >&2; exit 1; }
  work="$(mktemp -d)"
  trap "rm -rf '$work'" EXIT
  git clone --quiet --depth 1 "$repo" "$work/site"
  for item in "${items[@]}"; do
    [ -e "$work/site/$item" ] || { echo "$item is missing from GitHub. Nothing was changed." >&2; exit 1; }
  done
  # The links to the UW site would point to the page itself there, so leave them out.
  sed -i '/data-github-only/d' "$work/site/index.html"

  mkdir -p "$backup"
  for item in "${items[@]}"; do
    if [ -e "$dest/$item" ]; then cp -r "$dest/$item" "$backup/"; fi
  done
  for item in "${items[@]}"; do
    cp -r "$work/site/$item" "$dest/"
  done
  echo "Updated $dest. The previous files are in $backup"
}

main "$@"
