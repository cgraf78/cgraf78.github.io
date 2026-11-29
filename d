#!/usr/bin/env bash
# Shortcut bootstrap: curl -fsSL cgraf78.github.io/d | bash
set -euo pipefail

# The base repository is public, so clone it anonymously over HTTPS: a fresh
# host usually has no GitHub SSH key, and most hosts never get one. Hosts
# that push can switch the remote to SSH after bootstrap.
repo="${DOTFILES_REPOSITORY:-https://github.com/cgraf78/dotfiles.git}"
branch="${DOTFILES_BRANCH:-main}"

curl -fsSL https://raw.githubusercontent.com/cgraf78/dot/main/install.sh |
  bash -s -- --init --yes --branch "$branch" "$repo"
