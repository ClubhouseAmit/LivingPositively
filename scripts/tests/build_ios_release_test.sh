#!/usr/bin/env bash
set -euo pipefail

repository_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
temporary_root="$(mktemp -d)"
trap 'rm -rf "$temporary_root"' EXIT

mkdir -p "$temporary_root/scripts" "$temporary_root/ios/Flutter" "$temporary_root/bin"
cp "$repository_root/scripts/build_ios_release.sh" \
  "$repository_root/scripts/prepare_ios_google_sign_in_config.sh" \
  "$temporary_root/scripts/"

# Stands in for Flutter and records what it was asked to build.
cat > "$temporary_root/bin/flutter" <<'STUB'
#!/usr/bin/env bash
printf '%s\n' "$@" > flutter_arguments
STUB
chmod +x "$temporary_root/bin/flutter"

build() {
  (
    cd "$temporary_root"
    rm -f flutter_arguments
    env -u MIXPANEL_PROJECT_TOKEN \
      -u GOOGLE_SIGN_IN_SERVER_CLIENT_ID \
      -u GOOGLE_SIGN_IN_IOS_CLIENT_ID \
      -u GOOGLE_SIGN_IN_IOS_REVERSED_CLIENT_ID \
      PATH="$temporary_root/bin:$PATH" APPLE_SIGN_IN_ENABLED=true "$@" \
      bash scripts/build_ios_release.sh 2>&1
  )
}

fail() {
  echo "$1" >&2
  exit 1
}

# A missing or blank token stops the build and names the variable.
for setting in UNRELATED=1 MIXPANEL_PROJECT_TOKEN= 'MIXPANEL_PROJECT_TOKEN=  '; do
  if output="$(build "$setting")"; then
    fail "Expected the build to stop with: $setting"
  fi
  [[ "$output" == *'MIXPANEL_PROJECT_TOKEN must be set'* ]] ||
    fail "The message does not name the variable: $output"
  [[ ! -e "$temporary_root/flutter_arguments" ]] || fail 'Flutter was started.'
done

# A token reaches the app build and is never printed.
output="$(build MIXPANEL_PROJECT_TOKEN=synthetic-token)"
grep -qx -- '--dart-define=MIXPANEL_PROJECT_TOKEN=synthetic-token' \
  "$temporary_root/flutter_arguments" || fail 'The token was not passed.'
grep -qx -- '--dart-define=APPLE_SIGN_IN_ENABLED=true' \
  "$temporary_root/flutter_arguments" || fail 'The Apple setting was not passed.'
[[ "$output" != *synthetic-token* ]] || fail 'The token was printed.'

echo 'iOS release build configuration tests passed.'
