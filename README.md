# 驭屏 · DriveDeck 2.2.6

适用于小米背屏的多品牌车控应用。背屏仅显示专用车控界面，连接车主已登录绑定的官方 App 车控卡片以读取车况并提交控车操作。

## 功能

- 全背屏暗绿光影车况界面，包括实际续航、电量、车辆侧面图和右上角时钟。点击续航和电量区域刷新车况，时间下方显示英文星期。
- 八个可配置快捷位置，每页四个纯图标，默认第一页为车锁、后备箱、寻车、空调，左右滑动时手势跟随并平滑切换第二页。
- 大众安徽与众 07 官方车型图及大众安徽 App 原版控制图标。支持现有多品牌官方车控卡片预设。
- 主屏采用车况、设置两个标签，授权和车辆连接集中在设置页。背屏按钮使用带图标的全屏配置页。
- 四个背屏图标默认统一为浅白色。空调根据官方制热、制冷状态显示橙色或蓝色。
- 点击快捷图标请求官方原生控车动作，显示官方执行结果。车锁图标随实际锁车状态切换，解锁仅执行解锁。用户可启用操作密码，官方自身的授权及后备箱安全确认仍生效。
- 应用内功能永久免费。原车页面镜像投屏功能已移除。

## 安装

1. 安装原车官方 App，完成登录与车辆绑定。在驭屏的设置页打开 Shizuku，并完成授权。
2. 选择车辆品牌，连接官方车控卡片。大众安徽支持通过后台官方车辆页读取车况。
3. 在设置页进入「背屏按钮设置」，点击位置及功能图标，保存后回到车况页启动背屏控车。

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

签名 APK 输出为 `releases/DriveDeck-2.2.6.apk`。

## 车型图片与图标来源

- 与众 07 背屏使用用户提供的绿光侧面图，背景延伸至摄像头区域；同时保留大众安徽[官方车型页面](https://www.id.unyx.com/unyx07)公开的车型渲染图。
- 大众安徽控制图标来自用户提供的官方 App 1.28.0 中的 `uikit_lock`、`uikit_trunk_opened`、`uikit_whistle`、`uikit_air`、`uikit_unlock`、`uikit_window`、`uikit_charger`、`uikit_sync` 原图资源。
- 现有第三方组件许可证见 `app/assets/licenses/`。

## 当前验证状态

2.2.6 已安装至小米 17 Pro Max。大众安徽与众 07 实车测试期间，官方返回 409 km、92% 的车辆读数。

- 已通过背屏验证解锁、上锁、车窗通风、车窗关闭、鸣笛、闪灯、空调开启，均收到官方成功结果。
- 实测空调暖风橙色、极速降温蓝色，并将空调恢复为关闭、目标温度 24℃。动态定位修复后已复测空调启动及暖风颜色。
- 后备箱正常呈现官方安全确认并提交操作，官方未返回明确的开启成功结果，随后读取状态为关闭。
- 充电管理已通过原车页面定位，当前车辆未提供充电启停控件，实际充电操作需要车辆接入充电桩后验证。

其他品牌的车控卡片适配仍需各品牌实车验证。
