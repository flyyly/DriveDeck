[CmdletBinding(SupportsShouldProcess=$true)]
param(
    [string]$Adb = "adb",
    [string]$Bundle = "",
    [switch]$Remove
)
$ErrorActionPreference = "Stop"
$project = Split-Path -Parent $PSScriptRoot
$config = Get-Content -Raw -Encoding UTF8 (Join-Path $project "appcard\card.json") | ConvertFrom-Json
$cardId = [string]$config.id
if ($cardId -notmatch "^[A-Za-z0-9_.-]+$") { throw "Invalid card id in appcard/card.json" }
if (!$Bundle) { $Bundle = Join-Path $project ("releases\DriveDeck-AppCard-" + $config.version + ".zip") }
$Bundle = (Resolve-Path -LiteralPath $Bundle).Path
$publicRoot = "/data/system/theme_magic/users/0/back_screen_card"
$target = "$publicRoot/$cardId"
$appInfo = "/data/system/theme_magic/users/0/subscreencenter/config/appInfo.json"
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"

function Get-RootAppInfo {
    $raw = (& $Adb shell "su -c 'cat $appInfo'") -join "`n"
    if (!$raw.Trim()) { throw "Could not read appInfo.json with root." }
    return ,@($raw | ConvertFrom-Json)
}

if (!(& $Adb get-state 2>$null | Select-String -SimpleMatch "device")) { throw "No adb device is connected." }
$identity = (& $Adb shell "su -c id") -join " "
if ($LASTEXITCODE -ne 0 -or $identity -notmatch "uid=0") { throw "Root shell not available. This installer is only for a rooted device." }

$items = Get-RootAppInfo
$backup = Join-Path $project ("releases\appInfo-before-card-" + $stamp + ".json")
[IO.File]::WriteAllText($backup, ((ConvertTo-Json -InputObject @($items) -Depth 8) + "`n"), (New-Object Text.UTF8Encoding($false)))
Write-Host "Backed up card registry to $backup"

$remaining = @($items | Where-Object { $_.resId -ne $cardId })
if ($Remove) {
    if ($PSCmdlet.ShouldProcess($cardId, "Remove DriveDeck app card")) {
        $newItems = $remaining
        $root = Join-Path ([IO.Path]::GetTempPath()) ("dd-appinfo-" + [guid]::NewGuid().ToString("N") + ".json")
        [IO.File]::WriteAllText($root, ((ConvertTo-Json -InputObject @($newItems) -Compress -Depth 8) + "`n"), (New-Object Text.UTF8Encoding($false)))
        & $Adb push $root /data/local/tmp/dd_appinfo_new.json | Out-Null
        & $Adb shell "su -c 'cp /data/local/tmp/dd_appinfo_new.json $appInfo && chmod 777 $appInfo && rm -rf $target && rm -f /data/local/tmp/dd_appinfo_new.json'"
        & $Adb shell am force-stop com.xiaomi.subscreencenter | Out-Null
        Remove-Item -LiteralPath $root -Force
        Write-Host "Removed DriveDeck app card from the back screen list. Restart the back screen if it is still cached."
    }
    return
}

if (!(Test-Path -LiteralPath $Bundle)) { throw "Missing card bundle: $Bundle" }
$stage = Join-Path ([IO.Path]::GetTempPath()) ("dd-card-stage-" + [guid]::NewGuid().ToString("N"))
try {
    Expand-Archive -LiteralPath $Bundle -DestinationPath $stage -Force
    $remoteStage = "/data/local/tmp/dd_card_stage_" + $cardId
    & $Adb shell "rm -rf $remoteStage"
    & $Adb shell "mkdir -p $remoteStage" | Out-Null
    foreach ($leaf in @("description.xml", "meta.json", "rearscreen")) {
        & $Adb push (Join-Path $stage $leaf) "$remoteStage/$leaf" | Out-Null
    }
    & $Adb push (Join-Path $stage "app") "$remoteStage/" | Out-Null
    & $Adb push (Join-Path $stage "preview") "$remoteStage/" | Out-Null

    $fragment = Join-Path $project ("releases\DriveDeck-AppCard-" + $config.version + ".appinfo.json")
    $entry = (@(Get-Content -Raw -Encoding UTF8 $fragment | ConvertFrom-Json) | Where-Object { $_.resId -eq $cardId })[0]
    if (!$entry) { throw "appInfo fragment does not contain $cardId; run scripts/build_app_card.py first." }
    $newItems = @($remaining) + @($entry)
    $localJson = Join-Path $stage "__appInfo.json"
    [IO.File]::WriteAllText($localJson, ((ConvertTo-Json -InputObject @($newItems) -Compress -Depth 8) + "`n"), (New-Object Text.UTF8Encoding($false)))
    & $Adb push $localJson /data/local/tmp/dd_appinfo_new.json | Out-Null

    if ($PSCmdlet.ShouldProcess($cardId, "Install DriveDeck app card and merge appInfo.json")) {
        & $Adb shell "su -c 'rm -rf $target && mkdir -p $target && cp -R $remoteStage/. $target/ && chmod -R 777 $target && cp /data/local/tmp/dd_appinfo_new.json $appInfo && chmod 777 $appInfo && rm -rf $remoteStage && rm -f /data/local/tmp/dd_appinfo_new.json'"
        if ($LASTEXITCODE -ne 0) { throw "Root copy failed. The backup is at $backup" }
        & $Adb shell am force-stop com.xiaomi.subscreencenter | Out-Null
        $check = Get-RootAppInfo
        if (!(@($check | Where-Object { $_.resId -eq $cardId }))) { throw "Card was copied but appInfo.json merge was not confirmed. Restore from $backup if needed." }
        Write-Host "Installed DriveDeck app card. Reopen the back screen app list, or restart the phone if the list is still cached."
    }
} finally {
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
}
