#!/bin/sh
set -eu
plugin_dir="$HOME/.config/tmux/plugins/tpm"
if [ ! -d "$plugin_dir/.git" ]; then
  git clone --depth=1 https://github.com/tmux-plugins/tpm "$plugin_dir"
fi
tmux kill-session -t _tpm_setup >/dev/null 2>&1 || true
tmux new-session -d -s _tpm_setup
tmux set-environment -g TMUX_PLUGIN_MANAGER_PATH "$HOME/.config/tmux/plugins/"
"$plugin_dir/bin/install_plugins"
tmux kill-session -t _tpm_setup >/dev/null 2>&1 || true
