#!/data/data/com.termux/files/usr/bin/bash
# Create a release keystore and store it as GitHub secrets for this repo.
# Keep the .jks file and passwords safe: losing them means you can't update your app on Play.
set -euo pipefail

ALIAS="${1:-release}"
FILE="$HOME/keystores/$(basename "$(git rev-parse --show-toplevel)")-release.jks"
mkdir -p "$(dirname "$FILE")"

if [ -e "$FILE" ]; then
  echo "Keystore already exists at $FILE. Using it."
else
  keytool -genkeypair -v -keystore "$FILE" -alias "$ALIAS" \
    -keyalg RSA -keysize 2048 -validity 10000
fi

read -rsp "Keystore password (same as above): " STORE_PW; echo
read -rsp "Key password (press Enter if same): " KEY_PW; echo
KEY_PW="${KEY_PW:-$STORE_PW}"

base64 -w0 "$FILE" | gh secret set KEYSTORE_BASE64
printf '%s' "$STORE_PW" | gh secret set KEYSTORE_PASSWORD
printf '%s' "$ALIAS"    | gh secret set KEY_ALIAS
printf '%s' "$KEY_PW"   | gh secret set KEY_PASSWORD

echo "Secrets saved. Next builds will also make a signed release APK and AAB."
echo "Back up $FILE somewhere safe (not in this repo)."
