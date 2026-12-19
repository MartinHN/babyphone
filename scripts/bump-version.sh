#!/usr/bin/env bash
# Bump the app version shown on the page (#appVersion in docs/app.html) and the
# service-worker cache name (docs/sw.js) together, so installed PWAs refetch
# the shell and you can see on the phone which build is live.
#   scripts/bump-version.sh        # v4 -> v5
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
cur=$(grep -oE 'id="appVersion"[^>]*>v[0-9]+' docs/app.html | grep -oE '[0-9]+$')
new=$((cur + 1))
sed -i.bak -E "s|(id=\"appVersion\"[^>]*>)v[0-9]+|\1v$new|" docs/app.html
sed -i.bak -E "s|mic-stream-shell-v[0-9]+|mic-stream-shell-v$new|" docs/sw.js
rm -f docs/app.html.bak docs/sw.js.bak
echo "version v$cur -> v$new"
