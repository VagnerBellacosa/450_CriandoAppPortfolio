$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$target = Join-Path (Split-Path $src -Parent) 'bellacosa-portfolio-app'
if (Test-Path $target) { throw 'Pasta de destino já existe.' }
npx create-expo-app@latest $target --template blank
if ($LASTEXITCODE -ne 0) { throw 'Falha ao criar Expo' }
Set-Location $target
npx expo install @react-navigation/native @react-navigation/native-stack @react-navigation/bottom-tabs @react-navigation/drawer react-native-screens react-native-safe-area-context react-native-gesture-handler react-native-reanimated react-native-worklets @react-native-async-storage/async-storage expo-image-picker expo-file-system
if ($LASTEXITCODE -ne 0) { throw 'Falha ao instalar dependências' }
foreach ($item in @('App.js','src','tests','docs','README.md')) { Copy-Item (Join-Path $src $item) -Destination $target -Recurse -Force }
node --test tests/domain.test.cjs
