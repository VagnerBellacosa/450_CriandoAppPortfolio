#!/usr/bin/env bash
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
target="$(dirname "$src")/bellacosa-portfolio-app"
[ ! -e "$target" ] || { echo 'Destino já existe'; exit 1; }
npx create-expo-app@latest "$target" --template blank
cd "$target"
npx expo install @react-navigation/native @react-navigation/native-stack @react-navigation/bottom-tabs @react-navigation/drawer react-native-screens react-native-safe-area-context react-native-gesture-handler react-native-reanimated react-native-worklets @react-native-async-storage/async-storage expo-image-picker expo-file-system
cp -R "$src"/{App.js,src,tests,docs,README.md} .
node --test tests/domain.test.cjs
