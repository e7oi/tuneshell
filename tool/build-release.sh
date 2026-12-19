#!/usr/bin/env bash
# Builds the release APK with the identity of the build: commit, state of the
# working tree and day (FR-034, ADR-025).
#
#   tool/build-release.sh [--version X.Y.Z] [flutter build arguments...]
#
# Without --version: a development build (debug key, id net.trtl3.tuneshell.dev,
# "TuneShell dev"), installed next to the published app (ADR-028).
# With --version: the published build, as the release workflow makes it. It
# needs the production key in TUNESHELL_KEYSTORE_FILE, TUNESHELL_KEYSTORE_PASSWORD,
# TUNESHELL_KEY_ALIAS and TUNESHELL_KEY_PASSWORD; the version code is
# major * 10000 + minor * 100 + patch.
set -euo pipefail

root="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "build-release.sh: run it inside the Git checkout of TuneShell." >&2
  exit 1
}
cd "$root"

version=""
if [ "${1:-}" = "--version" ]; then
  version="${2:-}"
  shift 2 || true
fi

published=()
if [ -n "$version" ]; then
  # Same form as BuildInfo.parse (lib/domain/settings/app_info.dart).
  if ! [[ "$version" =~ ^(0|[1-9][0-9]{0,2})\.(0|[1-9][0-9]?)\.(0|[1-9][0-9]?)$ ]]; then
    echo "build-release.sh: version must be MAJOR.MINOR.PATCH, minor and patch under 100: '$version'." >&2
    exit 1
  fi
  if [ "$version" = "0.0.0" ]; then
    echo "build-release.sh: 0.0.0 would give version code 0." >&2
    exit 1
  fi
  if [ -z "${TUNESHELL_KEYSTORE_FILE:-}" ]; then
    echo "build-release.sh: a published build needs TUNESHELL_KEYSTORE_FILE (ADR-028)." >&2
    exit 1
  fi
  code=$(( BASH_REMATCH[1] * 10000 + BASH_REMATCH[2] * 100 + BASH_REMATCH[3] ))
  published=(
    --build-name="$version"
    --build-number="$code"
    --dart-define=BUILD_VERSION="$version"
  )
elif [ -n "${TUNESHELL_KEYSTORE_FILE:-}" ]; then
  # Gradle would sign with the production id while the app expects the
  # development one (artwork authority, ADR-028).
  echo "build-release.sh: TUNESHELL_KEYSTORE_FILE is set; pass --version or unset it." >&2
  exit 1
fi

commit="$(git rev-parse --short=7 HEAD)"
if [ -n "$(git status --porcelain)" ]; then dirty=true; else dirty=false; fi
day="$(date -u +%Y-%m-%d)"

echo "Build ${commit} (modified: ${dirty}, ${day}${version:+, version ${version}})"
flutter build apk --release \
  --dart-define=BUILD_COMMIT="${commit}" \
  --dart-define=BUILD_DIRTY="${dirty}" \
  --dart-define=BUILD_DATE="${day}" \
  ${published[@]+"${published[@]}"} \
  "$@"
