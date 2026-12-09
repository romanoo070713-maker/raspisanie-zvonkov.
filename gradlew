#!/usr/bin/env sh
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
GRADLE_VERSION="8.7"
GRADLE_ZIP_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"
CACHE_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/gradle-${GRADLE_VERSION}-bin"

if ! command -v gradle >/dev/null 2>&1; then
  mkdir -p "$CACHE_DIR"
  ZIP_FILE="$CACHE_DIR/gradle-${GRADLE_VERSION}-bin.zip"
  DIST_DIR="$CACHE_DIR/gradle-${GRADLE_VERSION}"
  if [ ! -x "$DIST_DIR/bin/gradle" ]; then
    echo "Downloading Gradle ${GRADLE_VERSION}..."
    curl -fsSL "$GRADLE_ZIP_URL" -o "$ZIP_FILE" || wget -qO "$ZIP_FILE" "$GRADLE_ZIP_URL"
    unzip -qo "$ZIP_FILE" -d "$CACHE_DIR"
    chmod +x "$DIST_DIR/bin/gradle"
  fi
  exec "$DIST_DIR/bin/gradle" "$@"
else
  exec gradle "$@"
fi
