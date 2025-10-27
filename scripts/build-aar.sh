#! /bin/bash

# Exit immediately if any command returns a non-zero status
set -e

trap 'echo "Build interrupted"; exit 1' INT

pushd android
./gradlew clean
./gradlew mylibrary:bundleReleaseAar
./gradlew mylibrary:bundleDebugAar

echo -e "✅ AARs built successfully: \n android/mylibrary/build/outputs/aar/mylibrary-debug.arr \n android/mylibrary/build/outputs/aar/mylibrary-release.arr"

 ./gradlew publishToMavenLocal

echo "✅ AARs published to mavenLocal: com.expoapp:mylibrary"
