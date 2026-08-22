#!/usr/bin/env bash
set -e

if ! command -v nix &> /dev/null
then
    [[ -t 0 ]] || exit 0
    echo "Install nix? (y/n)" && read YN && [[ "$YN" == "y" ]] || exit 0
    sh <(curl -L https://nixos.org/nix/install) --yes $(if [[ "$(uname)" == "Darwin" ]]; then echo; else echo "--daemon"; fi)
else
    nix-channel --add https://github.com/nix-community/home-manager/archive/release-25.11.tar.gz home-manager
    nix-channel --update
    if [[ "$(uname)" != "Darwin" ]]; then
        sed -Ei "s/(home.username = )\"lovanto\"/\1\"$(whoami)\"/" ~/.config/home-manager/home.nix
    fi
    USER=$(whoami) nix-shell '<home-manager>' -A install
fi
