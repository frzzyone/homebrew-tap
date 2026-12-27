#!/bin/bash
# Point each cask at its app's latest GitHub release, one commit per change.
# Tinykey is not here: its own release workflow updates its cask.
set -uo pipefail
cd "$(dirname "$0")"
failed=0

for app in tinyfin tinymail tinystream; do
  cask=Casks/$app.rb
  release=$(gh release view -R "frzzyone/$app" --json tagName,assets) || { failed=1; continue; }
  version=$(jq -r '.tagName | ltrimstr("v")' <<<"$release")
  # The file name the cask downloads, with the new version filled in.
  file=$(sed -n 's|^  url ".*/\(.*\)"$|\1|p' "$cask" | sed "s/#{version}/$version/")
  sha=$(jq -r --arg f "$file" '.assets[] | select(.name == $f) | .digest // "" | ltrimstr("sha256:")' <<<"$release")

  if ! [[ $version =~ ^[0-9]+(\.[0-9]+)*$ && $sha =~ ^[0-9a-f]{64}$ ]]; then
    echo "::error::$app: release $version has no usable $file, cask left alone"
    failed=1
    continue
  fi

  new=$(sed -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask")
  printf '%s\n' "$new" > "$cask"
  if git diff --quiet -- "$cask"; then
    echo "$app $version: up to date"
  else
    git commit -qm "$app $version" -- "$cask" && echo "$app $version: updated" || failed=1
  fi
done
exit $failed
