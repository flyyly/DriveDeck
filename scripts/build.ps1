[CmdletBinding()]
param(
    [string]$SdkRoot = $env:ANDROID_SDK_ROOT,
    [string]$ApktoolJar = $env:APKTOOL_JAR,
    [string]$BuildToolsVersion = '36.0.0',
    [string]$Platform = 'android-36',
    [string]$Keystore,
    [string]$KeyAlias = 'drivedeck',
    [string]$PasswordFile
)
$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
if (!$SdkRoot) { $SdkRoot = $env:ANDROID_HOME }
if (!$SdkRoot -or !$ApktoolJar) { throw 'Set Android SDK and APKtool paths using -SdkRoot and -ApktoolJar.' }
$SdkRoot = (Resolve-Path -LiteralPath $SdkRoot).Path
$ApktoolJar = (Resolve-Path -LiteralPath $ApktoolJar).Path
$platformJar = Join-Path $SdkRoot "platforms/$Platform/android.jar"
$tools = Join-Path $SdkRoot "build-tools/$BuildToolsVersion"
if (!(Test-Path -LiteralPath $platformJar)) { throw "Android platform jar missing: $platformJar" }

# APKtool's Windows AAPT2 process may not accept non-ASCII project paths.
# Build from an isolated temporary directory and copy just the APK back.
$stageRoot = Join-Path ([System.IO.Path]::GetTempPath()) ('DriveDeck-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $stageRoot | Out-Null
try {
    $stageApp = Join-Path $stageRoot 'app'
    New-Item -ItemType Directory -Path $stageApp | Out-Null
    foreach ($item in @('AndroidManifest.xml','apktool.yml','res','assets','smali','original')) {
        Copy-Item -LiteralPath (Join-Path (Join-Path $project 'app') $item) -Destination $stageApp -Recurse
    }
    $java = Join-Path $stageRoot 'java'
    $classes = Join-Path $stageRoot 'classes'
    $dex = Join-Path $stageRoot 'dex'
    $wrapper = Join-Path $stageRoot 'wrapper'
    New-Item -ItemType Directory -Path $java,$classes,$dex,$wrapper | Out-Null
    Get-ChildItem -LiteralPath (Join-Path $project 'src/main/java/com/drivedeck/rear') -Filter '*.java' -File | Copy-Item -Destination $java
    $sources = @(Get-ChildItem -LiteralPath $java -Filter '*.java' -File | ForEach-Object FullName)
    & javac -encoding UTF-8 --release 8 -classpath $platformJar -d $classes @sources
    if ($LASTEXITCODE -ne 0) { throw 'Java compilation failed.' }
    $helperJar = Join-Path $stageRoot 'helper.jar'
    & jar cf $helperJar -C $classes .
    if ($LASTEXITCODE -ne 0) { throw 'Helper jar creation failed.' }
    & (Join-Path $tools 'd8.bat') --min-api 31 --lib $platformJar --output $dex $helperJar
    if ($LASTEXITCODE -ne 0) { throw 'D8 compilation failed.' }
    Copy-Item -LiteralPath (Join-Path $stageApp 'original/AndroidManifest.xml') -Destination $wrapper
    Copy-Item -LiteralPath (Join-Path $dex 'classes.dex') -Destination $wrapper
    Compress-Archive -Path (Join-Path $wrapper '*') -DestinationPath (Join-Path $stageRoot 'helper.zip')
    $helperApk = Join-Path $stageRoot 'helper.apk'
    Move-Item -LiteralPath (Join-Path $stageRoot 'helper.zip') -Destination $helperApk
    $helperDecoded = Join-Path $stageRoot 'helper-decoded'
    & java -jar $ApktoolJar d -r -o $helperDecoded $helperApk
    if ($LASTEXITCODE -ne 0) { throw 'Helper disassembly failed.' }
    $smaliPath = Join-Path $stageApp 'smali/com/drivedeck/rear'
    foreach ($prefix in @('DriveDeckUi','VwWidgetAdapter','ControlPager','VwLiveBridge','VwLiveCommand')) { Get-ChildItem -LiteralPath $smaliPath -Filter ($prefix+'*.smali') -File | Remove-Item -Force }
    Get-ChildItem -LiteralPath (Join-Path $helperDecoded 'smali/com/drivedeck/rear') -File | Copy-Item -Destination $smaliPath
    $unsigned = Join-Path $stageRoot 'unsigned.apk'
    & java -jar $ApktoolJar b $stageApp -o $unsigned
    if ($LASTEXITCODE -ne 0) { throw 'APKtool build failed.' }
    $aligned = Join-Path $stageRoot 'aligned.apk'
    & (Join-Path $tools 'zipalign.exe') -f -p 4 $unsigned $aligned
    if ($LASTEXITCODE -ne 0) { throw 'APK alignment failed.' }
    $releaseFolder = Join-Path $project 'releases'
    New-Item -ItemType Directory -Path $releaseFolder -Force | Out-Null
    if ($Keystore) {
        $Keystore = (Resolve-Path -LiteralPath $Keystore).Path
        if ($PasswordFile) { $env:DRIVEDECK_SIGN_PASSWORD = (Get-Content -LiteralPath $PasswordFile -Raw).Trim() }
        if (!$env:DRIVEDECK_SIGN_PASSWORD) { throw 'Provide the signing password through DRIVEDECK_SIGN_PASSWORD or -PasswordFile.' }
        $signed = Join-Path $stageRoot 'DriveDeck-2.3.4.apk'
        & (Join-Path $tools 'apksigner.bat') sign --ks $Keystore --ks-key-alias $KeyAlias --ks-pass env:DRIVEDECK_SIGN_PASSWORD --key-pass env:DRIVEDECK_SIGN_PASSWORD --v4-signing-enabled false --out $signed $aligned
        if ($LASTEXITCODE -ne 0) { throw 'APK signing failed.' }
        & (Join-Path $tools 'apksigner.bat') verify $signed
        if ($LASTEXITCODE -ne 0) { throw 'APK signature verification failed.' }
        $final = Join-Path $releaseFolder 'DriveDeck-2.3.4.apk'
        Copy-Item -LiteralPath $signed -Destination $final -Force
    } else {
        $final = Join-Path $releaseFolder 'DriveDeck-2.3.4-unsigned.apk'
        Copy-Item -LiteralPath $aligned -Destination $final -Force
    }
    Write-Host "Built $final"
} finally {
    if ($PasswordFile) { Remove-Item Env:DRIVEDECK_SIGN_PASSWORD -ErrorAction SilentlyContinue }
    $resolvedStage = (Resolve-Path -LiteralPath $stageRoot).Path
    $temp = (Resolve-Path -LiteralPath ([System.IO.Path]::GetTempPath())).Path
    if ($resolvedStage.StartsWith($temp.TrimEnd('\')+'\',[System.StringComparison]::OrdinalIgnoreCase) -and (Split-Path -Leaf $resolvedStage).StartsWith('DriveDeck-')) {
        Remove-Item -LiteralPath $resolvedStage -Recurse -Force
    }
}
