#!/usr/bin/env bash
set -euo pipefail

pidfile=.matato-testing/site.pid
log=.matato-testing/site.log

start() {
  [[ ! -e $pidfile && -s dist/index.html ]] || return 1
  python3 -u -m http.server 18765 --bind 127.0.0.1 --directory dist \
    </dev/null >"$log" 2>&1 &
  local pid=$!
  echo "$pid" >"$pidfile"
  for ((i=0; i<100; i++)); do
    kill -0 "$pid" 2>/dev/null || return 1
    if grep -q '^Serving HTTP on 127.0.0.1' "$log"; then
      curl --noproxy '*' -fsS --max-time 3 http://127.0.0.1:18765/ >/dev/null
      return
    fi
    sleep 0.1
  done
  return 1
}

running() {
  [[ -e /proc/$1/stat ]] && ! grep -q ') Z ' "/proc/$1/stat"
}

stop() {
  [[ -f $pidfile ]] || return 0
  local pid
  read -r pid <"$pidfile"
  [[ $pid =~ ^[1-9][0-9]*$ ]] || return 1
  if running "$pid"; then
    [[ /proc/$pid/cwd -ef . ]] || return 1
    kill "$pid" || ! running "$pid"
  fi
  for ((i=0; i<50; i++)); do
    if ! running "$pid"; then
      rm -f "$pidfile" "$log"
      return 0
    fi
    sleep 0.1
  done
  return 1
}

case ${1:-} in
  start) start ;;
  stop) stop ;;
  *) exit 2 ;;
esac
