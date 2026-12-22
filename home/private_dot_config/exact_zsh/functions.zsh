update-dotfiles() {
  local add_untracked=false
  if [[ "${1:-}" == "--add-untracked" ]]; then
    add_untracked=true
  fi

  (
    local chezmoi_repo
    chezmoi_repo=$(git -C "$(chezmoi source-path 2>/dev/null)" rev-parse --show-toplevel 2>/dev/null || echo "$HOME/.local/share/chezmoi")
    local repos=(
      "$chezmoi_repo"
      "$HOME/sd"
    )

    for repo in "${repos[@]}"; do
      if [ -d "$repo" ] && [ -d "$repo/.git" ]; then
        echo "--- Syncing $repo ---"
        cd "$repo" || continue

        local untracked
        untracked=$(git ls-files --others --exclude-standard)
        if [[ -n "$untracked" ]]; then
          if $add_untracked; then
            echo "Adding untracked files:"
            echo "$untracked" | sed 's/^/  /'
            echo "$untracked" | xargs git add
          else
            echo "⚠ Untracked files (use 'update-dotfiles --add-untracked' to include):"
            echo "$untracked" | sed 's/^/  /'
          fi
        fi

        git add -u
        if ! git diff-index --quiet HEAD --; then
          git commit -m "dotfiles sync $(date +%Y-%m-%d)" || true
        fi

        echo "Pulling..."
        git pull origin main || echo "Warning: Failed to pull $repo"
        echo "Pushing..."
        git push -u origin main || echo "Warning: Failed to push $repo"
        echo ""
      fi
    done

    if command -v pass >/dev/null 2>&1 && [ -d "${PASSWORD_STORE_DIR:-$HOME/.password-store}/.git" ]; then
      echo "--- Syncing pass ---"
      pass git pull --rebase origin main || echo "Warning: Failed to pull pass"
      pass git push origin main || echo "Warning: Failed to push pass"
      echo ""
    fi
  )
}

ud() {
  update-dotfiles "$@" && chezmoi apply && source ~/.zshrc
}

c() {
  local cols sep history_db opener
  cols=$((COLUMNS / 3)); sep='{::}'
  if [[ "$OSTYPE" == darwin* ]]; then
    history_db="$HOME/Library/Application Support/Google/Chrome/Default/History"; opener=open
  else
    history_db="$HOME/.config/google-chrome/Default/History"; opener=xdg-open
  fi
  [[ -f "$history_db" ]] || { print -u2 'Chrome history not found'; return 1; }
  cp -f "$history_db" /tmp/chrome-history.$$
  sqlite3 -separator "$sep" /tmp/chrome-history.$$ "select substr(title,1,$cols),url from urls order by last_visit_time desc" |
    awk -F "$sep" '{printf "%-'"$cols"'s  \033[36m%s\033[m\n",$1,$2}' |
    fzf --ansi --multi | sed 's#.*\(https*://\)#\1#' | xargs "$opener"
  rm -f /tmp/chrome-history.$$
}

man-find() { local f; f=$(fd . "${MANPATH:-/usr/share/man}/man${1:-1}" -t f -x echo {/.} | fzf) && man "$f"; }
mkcd() { mkdir -p "$1" && cd "$1"; }
tm() {
  if [[ "$TERM_PROGRAM" == "iTerm.app" || "$LC_TERMINAL" == "iTerm2" ]]; then
    tmux -CC new -A -D -s main -c "$PWD"
  else
    tmux new -A -D -s main -c "$PWD"
  fi
}
o() { if command -v open >/dev/null; then open "http://$1"; else xdg-open "http://$1"; fi; }

tunnel() {
  local spec="$1"
  local host="${2:-mac-studio}"

  if [[ -z "$spec" ]]; then
    echo "Usage: tunnel <port|local_port:remote_port> [ssh_host]" >&2
    echo "Example: tunnel 6789" >&2
    echo "Example: tunnel 8888:6789 mac-studio" >&2
    return 2
  fi

  local local_port remote_port
  if [[ "$spec" == *:* ]]; then
    local_port="${spec%%:*}"
    remote_port="${spec##*:}"
  else
    local_port="$spec"
    remote_port="$spec"
  fi

  if ! [[ "$local_port" =~ '^[0-9]+$' && "$remote_port" =~ '^[0-9]+$' ]]; then
    echo "Invalid port spec: $spec" >&2
    echo "Expected: 6789 or 8888:6789" >&2
    return 2
  fi

  echo "Forwarding:"
  echo "  local  http://localhost:${local_port}"
  echo "  remote ${host}:localhost:${remote_port}"
  echo
  echo "Press Ctrl-C to stop."

  ssh -N -L "127.0.0.1:${local_port}:127.0.0.1:${remote_port}" "$host"
}
