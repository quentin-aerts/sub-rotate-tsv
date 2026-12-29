#!/bin/sh
set -eu
db="${1:?sqlite db path required}"
sqlite3 -noheader "$db" "SELECT name, conf_path FROM jobs ORDER BY name;" | while IFS='|' read -r name conf; do
  res="pass"
  logrotate -d "$conf" >/dev/null 2>&1 || res="fail"
  printf '%s\t%s\t%s\n' "$name" "$conf" "$res"
done