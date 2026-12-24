#!/bin/sh
# Instala o script e o atalho Control+Option+Command+T.
set -eu

main() {
  repo="https://github.com/0kira-vgl/restart-touchbar/archive/refs/heads/main.tar.gz"
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL "$repo" | tar -xz -C "$tmp" --strip-components 1

  bin="$HOME/.local/bin"
  workflow="$HOME/Library/Services/Reiniciar Touch Bar.workflow"
  mkdir -p "$bin" "$workflow/Contents"
  cp "$tmp/restart-touchbar" "$bin/restart-touchbar"
  chmod +x "$bin/restart-touchbar"
  cp "$tmp/service/Contents/"* "$workflow/Contents/"

  defaults write pbs NSServicesStatus -dict-add \
    '"(null) - Reiniciar Touch Bar - runWorkflowAsService"' \
    '{ "key_equivalent" = "@~^t"; }'
  /System/Library/CoreServices/pbs -update

  echo "Pronto. Aperte Control+Option+Command+T para reiniciar a Touch Bar."
}

main
