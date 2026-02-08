#!/bin/zsh
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
JAR="$DIR/tcpserver-1.0-SNAPSHOT.jar"

# JavaFX module path (mac arm64 jars)
FX_MP="$(find "$HOME/.m2/repository/org/openjfx" -type f -name "*mac-aarch64*.jar" 2>/dev/null | tr '\n' ':' | sed 's/:$//')"

if [[ -z "$FX_MP" ]]; then
  echo "ERROR: JavaFX mac-aarch64 jars not found in ~/.m2. Run: mvn javafx:run once to download them."
  exit 1
fi

java --module-path "$FX_MP" --add-modules javafx.controls,javafx.fxml -cp "$JAR" view.ServerApp
