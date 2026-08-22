#!/bin/bash

# Quattro shell plugins (bar widgets), installed from git via `omarchy plugin add`.
# Not vendored here: each plugin is its own git repo managed by
# `omarchy plugin add`/`update`, so we install by URL instead of copying
# cloned plugin folders into this repo.
plugins=(
  "https://github.com/yuters/omarchy-flight-radar"
)

for url in "${plugins[@]}"; do
  echo "Adding shell plugin: $url"
  if output=$(omarchy plugin add "$url" --enable --yes 2>&1); then
    echo "$output"
  elif grep -q "already used" <<<"$output"; then
    echo "Already installed, skipping."
  else
    echo "$output" >&2
    echo "❌ Failed to add plugin: $url" >&2
    exit 1
  fi
done

echo "All shell plugins installed successfully."
