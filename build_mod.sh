#!/usr/bin/env bash
set -euo pipefail

echo "=== Building Glacite Profit (Fabric 26.2) ==="

if ! command -v java >/dev/null 2>&1; then
  echo "[ERROR] Java 25 is not installed. Install Temurin JDK 25 from https://adoptium.net/"
  exit 1
fi

if [ -x "./gradlew" ]; then
  ./gradlew build
elif command -v gradle >/dev/null 2>&1; then
  gradle build
else
  echo "[ERROR] Gradle is not installed."
  echo "Install Gradle 9.5.1+ OR push this folder to a free GitHub repo and download the compiled .jar from the Actions tab."
  exit 1
fi

echo ""
echo "[SUCCESS] Drop build/libs/glaciteprofit-2.0.0.jar (NOT -sources.jar or .zip) into your Modrinth Fabric 26.2 mods/ folder!"
ls -lh build/libs/
