#!/bin/sh
set -e

MAVEN_VERSION="3.9.6"
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
MAVEN_HOME_DIR="$HOME/.m2/wrapper/apache-maven-$MAVEN_VERSION"
MAVEN_TAR="/tmp/apache-maven-$MAVEN_VERSION-bin.tar.gz"
MAVEN_URL="https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/$MAVEN_VERSION/apache-maven-$MAVEN_VERSION-bin.tar.gz"

if [ ! -x "$MAVEN_HOME_DIR/bin/mvn" ]; then
  echo "Maven nao encontrado. Baixando Apache Maven $MAVEN_VERSION (apenas na primeira vez)..."
  mkdir -p "$HOME/.m2/wrapper"
  curl -fsSL "$MAVEN_URL" -o "$MAVEN_TAR"
  tar -xzf "$MAVEN_TAR" -C "$HOME/.m2/wrapper"
  rm -f "$MAVEN_TAR"
fi

exec "$MAVEN_HOME_DIR/bin/mvn" "$@"
