#!/bin/sh

# Minimal Gradle wrapper: downloads the Gradle distribution named in
# gradle/wrapper/gradle-wrapper.properties and runs it with java.

APP_BASENAME=$(dirname "$0")
APP_HOME=$(cd "$APP_BASENAME" && pwd)

CLASSPATH="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

# Java check
if [ -z "$JAVA_HOME" ] ; then
  JAVACMD=java
else
  JAVACMD="$JAVA_HOME/bin/java"
fi

if ! command -v "$JAVACMD" >/dev/null 2>&1 ; then
  echo "ERROR: JAVA_HOME is not set and no 'java' command could be found." >&2
  exit 1
fi

# Parse the distribution URL from the properties file
DIST_URL=$(grep '^distributionUrl=' "$APP_HOME/gradle/wrapper/gradle-wrapper.properties" | cut -d= -f2- | sed 's/\\//g')

if [ -z "$DIST_URL" ] ; then
  echo "ERROR: could not read distributionUrl from gradle-wrapper.properties" >&2
  exit 1
fi

# Cache directory for downloaded distributions
if [ -n "$GRADLE_USER_HOME" ] ; then
  GRADLE_HOME_BASE="$GRADLE_USER_HOME/wrapper/dists"
else
  GRADLE_HOME_BASE="$HOME/.gradle/wrapper/dists"
fi

DIST_NAME=$(basename "$DIST_URL" .zip)
DIST_DIR="$GRADLE_HOME_BASE/$DIST_NAME"

if [ ! -d "$DIST_DIR" ] ; then
  echo "Downloading Gradle distribution: $DIST_URL" >&2
  mkdir -p "$GRADLE_HOME_BASE"
  ZIP_FILE="$DIST_DIR/dist.zip"
  mkdir -p "$DIST_DIR"
  if command -v curl >/dev/null 2>&1 ; then
    curl -sSL "$DIST_URL" -o "$ZIP_FILE" || { echo "ERROR: download failed" >&2; exit 1; }
  elif command -v wget >/dev/null 2>&1 ; then
    wget -qO "$ZIP_FILE" "$DIST_URL" || { echo "ERROR: download failed" >&2; exit 1; }
  else
    echo "ERROR: need curl or wget to download Gradle" >&2
    exit 1
  fi
  if command -v unzip >/dev/null 2>&1 ; then
    (cd "$DIST_DIR" && unzip -q "$ZIP_FILE") || { echo "ERROR: unzip failed" >&2; exit 1; }
    rm -f "$ZIP_FILE"
  else
    echo "ERROR: need unzip to extract Gradle" >&2
    exit 1
  fi
fi

GRADLE_BIN=$(find "$DIST_DIR" -name gradle -type f -path '*/bin/*' | head -1)

if [ -z "$GRADLE_BIN" ] ; then
  echo "ERROR: gradle binary not found after extraction" >&2
  exit 1
fi

exec "$GRADLE_BIN" "$@"