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
