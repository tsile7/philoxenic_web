#!/usr/bin/env bash
# Build the Flutter web app and upload it to Afrihost over FTPS.
# Asks for the FTP host, user and password each run; nothing is saved.
set -euo pipefail

cd "$(dirname "$0")/.."

FLUTTER="${FLUTTER:-flutter}"
command -v "$FLUTTER" >/dev/null || FLUTTER="$HOME/development/flutter/bin/flutter"

# Afrihost's FTP certificate only covers the server name, not the domain.
read -rp "FTP host [otachi.aserv.co.za]: " FTP_HOST
FTP_HOST="${FTP_HOST:-otachi.aserv.co.za}"
read -rp "FTP username: " FTP_USER
read -rsp "FTP password: " FTP_PASS; echo
read -rp "Remote folder [public_html]: " REMOTE_DIR
REMOTE_DIR="${REMOTE_DIR:-public_html}"

echo "Checking FTP login..."
if ! curl -sS --ssl-reqd --user "$FTP_USER:$FTP_PASS" \
    "ftp://$FTP_HOST/$REMOTE_DIR/" -l >/dev/null; then
  echo "Could not log in (see the curl error above). Check the host is otachi.aserv.co.za"
  echo "and the username is your cPanel or FTP account, not your ClientZone email."
  exit 1
fi

echo "Building release..."
"$FLUTTER" build web --release --base-href /

cd build/web
FILES=(find . -type f ! -name .DS_Store ! -name .last_build_id)
total=$("${FILES[@]}" | wc -l | tr -d ' ')
n=0
failed=0
while IFS= read -r -d '' f; do
  rel="${f#./}"
  n=$((n + 1))
  printf '[%s/%s] %s\n' "$n" "$total" "$rel"
  if ! curl -sS --ssl-reqd --ftp-create-dirs \
      --user "$FTP_USER:$FTP_PASS" \
      -T "$f" "ftp://$FTP_HOST/$REMOTE_DIR/$rel"; then
    echo "  FAILED: $rel"
    failed=$((failed + 1))
  fi
  if [ "$failed" -ge 3 ] && [ "$n" -eq "$failed" ]; then
    echo "First uploads all failed; stopping."
    break
  fi
done < <("${FILES[@]}" -print0)

unset FTP_PASS
if [ "$failed" -eq 0 ]; then
  echo "DEPLOY OK: uploaded $total files to $REMOTE_DIR"
else
  echo "DEPLOY INCOMPLETE: $failed of $total files failed"
  exit 1
fi
