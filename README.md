# 驭屏 · DriveDeck 2.2.4

适用于小米背屏的多品牌车控应用。背屏仅显示专用车控界面，连接车主已登录绑定的官方 App 车控卡片以读取车况并提交控车操作。

## 功能

- 全背屏暗绿光影车况界面，包括实际续航、电量、车辆侧面图和右上角时钟。点击续航和电量区域刷新车况，时间下方显示英文星期。
- 八个可配置快捷位置，每页四个纯图标，默认第一页为车锁、后备箱、寻车、空调，左右滑动切换第二页。
- 大众安徽与众 07 官方车型图及大众安徽 App 原版控制图标。支持现有多品牌官方车控卡片预设。
- 车辆控制依赖官方 App 提供的实际可用动作。原有控车确认与 PIN 流程保留，官方未提供或停用的功能显示不可用状态。
- 应用内功能永久免费。原车页面镜像投屏功能已移除。

## 安装

1. 安装原车官方 App，完成登录与车辆绑定，启动 Shizuku 并授权驭屏。
2. 选择车辆品牌，连接官方车控卡片。大众安徽支持通过后台官方车辆页读取车况。
3. 在主屏进入「背屏按钮设置」，配置两页按钮，保存后启动背屏控车。

本次版本的应用包名为 `com.drivedeck.app`，采用独立的 DriveDeck 发布签名，因此早期版本的设置以及卡片绑定需重新配置。

## 目录

```text
app/                       APKtool 可重新构建的工程
  AndroidManifest.xml      Android 应用清单
  apktool.yml              版本及资源配置
  assets/                  车型预设、官方公开车图和参考 App 控车图标
  res/                     Android 资源
  smali/                   恢复的底层背屏及车控实现
src/main/java/             新增 UI、按键分页、大众安徽卡片和车辆页适配 Java 源码
scripts/build.ps1          编译 Java、合并 DEX、构建 APK 及签名
docs/vehicle-adapters.md   车型和控车适配说明
releases/                  本地 APK 输出目录
```

原始工程源码已遗失，底层采用可重建的 smali 源形式。项目不包含官方 APP 安装包、签名私钥或密码。

## 构建（Windows）

预先安装 JDK 17 或更高版本、Android SDK Platform 36、Build Tools 36.0.0、APKtool 2.11.1 或兼容版本，并让 `java`、`javac`、`jar` 位于 PATH。

```powershell
.\scripts\build.ps1 -SdkRoot 'D:\dev\android-sdk' -ApktoolJar 'D:\dev\apktool\apktool.jar'
```

签名发布时通过环境变量 `DRIVEDECK_SIGN_PASSWORD` 或密码文件传入本地签名密码。

```powershell
.\scripts\build.ps1 `
  -SdkRoot 'D:\dev\android-sdk' `
  -ApktoolJar 'D:\dev\apktool\apktool.jar' `
  -Keystore 'D:\path\release.p12' -KeyAlias 'drivedeck' `
  -PasswordFile 'D:\path\signing-password.txt'
```

签名 APK 输出为 `releases/DriveDeck-2.2.4.apk`。

## 车型图片与图标来源

- 与众 07 背屏使用用户提供的绿光侧面图，背景延伸至摄像头区域；同时保留大众安徽[官方车型页面](https://www.id.unyx.com/unyx07)公开的车型渲染图。
- 大众安徽控制图标来自用户提供的官方 App 1.28.0 中的 `uikit_lock`、`uikit_trunk_opened`、`uikit_whistle`、`uikit_air`、`uikit_unlock`、`uikit_window`、`uikit_charger`、`uikit_sync` 原图资源。
- 现有第三方组件许可证见 `app/assets/licenses/`。

## 当前验证状态

2.2.4 已安装到小米 17 Pro Max，背屏显示来自大众安徽官方车辆页的实时车况（测试时为 414 km、93%），验证了点击里程刷新、两页快捷图标切换以及英文星期显示。

本次测试时官方 App 允许空调操作，车锁、后备箱、寻车等在原车界面处于不可用状态。控车命令须由车主主动确认，测试未实际发送控车命令。其他品牌的车控卡片适配仍需各品牌实车验证。
