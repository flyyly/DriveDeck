# 驭屏 · DriveDeck

面向具备小型背面显示屏的 Android 手机的多品牌车控工具。支持原车 App 的桌面控车卡片与原车页面镜像，使用已登录的官方车控应用执行车辆操作。

## 功能

- 暗黑风的手机设置页与横向背屏车控页，可切换官方车控卡片及原车投屏模式。
- 从官方卡片读取实时提供的车图、续航、电量、更新时间和控车按钮；支持多页控制和单独的快捷工具页。
- 支持已有 30 个车型品牌预设，新增大众安徽中号/大号控车小组件的资源映射和控件识别。
- 保留 Shizuku、官方应用登录、系统授权、原有控车确认及 PIN 流程。所有应用内功能免费使用。

## 安装与使用

1. 安装原车官方 App 并完成登录、车辆绑定。
2. 安装并启动 Shizuku，允许驭屏使用它。
3. 在驭屏中选择品牌。需要在背屏显示独立控车页面时，选择车控卡片模式并连接官方卡片；也可切换原车投屏模式。
4. 启动背屏投屏。快捷按钮以实际绑定的官方卡片当前提供的能力为准。
5. 在背屏点「更多」可切换控车页，并使用刷新、打开官方 App、返回系统背屏等快捷操作。

不同品牌、车型、官方 App 版本提供的控车能力会有差异。大众安徽 1.28.0 的资源已静态分析，原生卡片布局包含四个车控槽位；车锁、寻车、空调、充电等具体动作由原车卡片提供，需在真机已登录状态下确认。更多原车功能可以通过投屏操作。

## 项目结构

```text
app/                       APKtool 可构建工程（从原 APK 恢复）
  AndroidManifest.xml      Android 应用清单
  apktool.yml               版本与资源配置
  assets/                   车型预设和原有资源
  res/                      Android 资源
  smali/                    恢复的底层投屏及车控实现
src/main/java/              新增的原生 UI 和车型适配 Java 源码
scripts/build.ps1           编译 Java、合并 DEX、编译 APK、对齐与签名
releases/                   本地 APK 输出目录（忽略 APK 文件）
```

原始工程源码已遗失，现有底层以可重建的 smali 源形式保存；新界面和大众安徽适配源码以 Java 形式保存。通过构建脚本可重新编译新增 Java，再构建整个 APK。原 APK 的内部包名保留，用于兼容已有授权、车控和投屏逻辑。

## 本地构建（Windows）

安装 JDK 17 或更高版本、Android SDK Platform 36、Build Tools 36.0.0 以及 APKtool 2.11.1（或兼容版本），确保 `java`、`javac`、`jar` 位于 PATH。

```powershell
.\scripts\build.ps1 -SdkRoot 'D:\dev\android-sdk' -ApktoolJar 'D:\dev\apktool\apktool.jar'
```

上述命令生成 `releases/DriveDeck-2.0.0-unsigned.apk`。正式签名构建时，使用自己的签名密钥并通过环境变量 `DRIVEDECK_SIGN_PASSWORD` 或本地密码文件传入密码。

```powershell
.\scripts\build.ps1 `
  -SdkRoot 'D:\dev\android-sdk' `
  -ApktoolJar 'D:\dev\apktool\apktool.jar' `
  -Keystore 'D:\path\release.p12' -KeyAlias 'your-alias' `
  -PasswordFile 'D:\path\signing-password.txt'
```

签名 APK 输出到 `releases/DriveDeck-2.0.0.apk`。签名凭据及第三方官方 App 安装包不属于项目仓库。

## 验证状态

- Android 12+（minSdk 31），Xiaomi 背屏需要设备支持的外部显示与 Shizuku 运行权限。
- 由于开发环境未连接安卓设备，构建和签名可以静态验证，车控指令、背屏触摸和官方车图仍需真机联调。
- 现有第三方组件许可证见 `app/assets/licenses/`。
