# 驭屏 · DriveDeck 2.3.4

适用于小米背屏的多品牌车控应用。背屏仅显示专用车控界面，连接车主已登录绑定的官方 App 车控卡片以读取车况并提交控车操作。

## 功能

- 全背屏暗绿光影车况界面，包括实际续航、电量、车辆侧面图和右上角时钟。点击续航和电量区域刷新车况，时间下方显示英文星期，点击时钟仅保留当前画面。
- 背屏两页各有四个可配置位置，从大众安徽的 14 个快捷项中挑选。左右滑动时，按钮随手势平滑切换。
- 大众安徽与众 07 官方车型图及大众安徽 App 原版控制图标。支持现有多品牌官方车控卡片预设。
- 主屏采用黑底、暖金强调色和圆形车控图标，提供车况和设置两个标签。车辆应用、官方车况小组件及背屏按钮均使用独立全屏页面。
- 车辆应用目录完整展示 30 个品牌及真实车标，按拼音 A–Z 排序。已安装的可用适配可选中，未安装或待适配项目显示状态。官方同名车况小组件合并展示，优先保留当前绑定。
- 背屏图标统一使用浅白色，执行时短暂缩放，异常时轻微抖动。极速升温和极速降温启用时分别显示橙色和蓝色。
- 点击快捷图标请求官方原生控车动作。车锁使用一个按钮，根据实际状态在上锁和仅解锁之间切换。用户可启用操作密码，官方自身的授权及安全确认仍生效。后备箱、远程启动和临停的官方确认可在背屏按钮区处理。
- 背屏应用卡入口提供「驭屏车控」MAML 应用卡和轻量 `CardEntry` 入口，在系统背屏应用卡列表中点击即可回到完整车控界面。卡片包与安装限制见 `docs/app-card.md`。
- 应用内功能永久免费。原车页面镜像投屏功能已移除。

## 安装

1. 安装原车官方 App，完成登录与车辆绑定。在驭屏的设置页打开 Shizuku，并完成授权。
2. 选择车辆品牌，连接官方车控卡片。大众安徽支持通过后台官方车辆页读取车况。
3. 在设置页进入「背屏按钮设置」，点击位置及功能图标，保存后回到车况页启动背屏控车。

本次版本的应用包名为 `com.drivedeck.app`，采用独立的 DriveDeck 发布签名，2.3.0 可原位升级并保留设置与卡片绑定。

## 背屏应用卡入口

`releases/DriveDeck-AppCard-1.0.0.zip` 是「驭屏车控」应用卡包。点击卡片后通过 `com.drivedeck.app.action.OPEN_REAR` 调用 `CardEntry`：已有背屏会话时直接回到车控画面；冷启动时在主屏拉起 `Panel`，由原有 `autoProject()` 自动投屏。

普通 APK 不能自行写入小米的背屏应用卡列表。当前设备（HyperOS 4.0.10.0）可通过 root 安装，运行 `scripts/install_app_card_root.ps1` 即可写入卡片并合并 `appInfo.json`；没有 root 的设备需要等待该卡上架小米主题商店/应用卡中心，或使用由用户自行安装的系统级增强环境。完整说明与真机验证结果见 `docs/app-card.md`。

## 目录

```text
app/                       APKtool 可重新构建的工程
  AndroidManifest.xml      Android 应用清单
  apktool.yml              版本及资源配置
  assets/                  车型预设、官方公开车图和参考 App 控车图标
  res/                     Android 资源
  smali/                   恢复的底层背屏及车控实现
src/main/java/             新增 UI、按键分页、大众安徽卡片和车辆页适配 Java 源码
appcard/                   背屏应用卡 MAML 源码、图标和预览图
scripts/build.ps1          编译 Java、合并 DEX、构建 APK 及签名
scripts/build_app_card.py  打包 DriveDeck 应用卡 ZIP/MRC 与 appInfo 注册片段
docs/app-card.md           应用卡入口、构建、安装及验证说明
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

签名 APK 输出为 `releases/DriveDeck-2.3.4.apk`。应用卡包使用 Python 标准库即可重新打包；只有修改卡面图片时才需要先运行 `scripts/make_appcard_art.py`（Pillow）。

```powershell
python .\scripts\build_app_card.py
```

输出 `releases/DriveDeck-AppCard-1.0.0.zip`、`releases/DriveDeck-AppCard-1.0.0.mrc` 以及供 root 安装使用的 `releases/DriveDeck-AppCard-1.0.0.appinfo.json`。

## 车型图片与图标来源

- 与众 07 背屏使用用户提供的绿光侧面图，背景延伸至摄像头区域；同时保留大众安徽[官方车型页面](https://www.id.unyx.com/unyx07)公开的车型渲染图。
- 大众安徽快捷车控图标来自用户提供的官方 App 1.28.0 中 `assets/carControl` 下的 `ui/icon_remote_control_*.svg`、`control/autoWindow.svg`、`control/quickWarm.svg`、`control/quickCool.svg` 和 `svg/car_12v_icon.svg`，转换成 PNG 后随 APK 打包。
- 车标来自 [car-logos-dataset](https://github.com/filippofilip95/car-logos-dataset) v2.9.0、大众汽车公开标志及其他公开品牌资料，逐项来源记录在 `app/assets/brand-logos/sources.json`。
- 现有第三方组件许可证见 `app/assets/licenses/`。

## 当前验证状态

2.2.7 已安装至小米 17 Pro Max。已验证 30 个品牌的选择目录及滚动时固定的返回栏、独立官方小组件选择页、清理大众安徽旧的预览绑定、空调启动和关闭时的图标进度与状态动效，以及后备箱官方安全确认条的取消操作。此前 2.2.6 大众安徽与众 07 实车测试期间，官方返回 409 km、92% 的车辆读数。

2.3.4 恢复车锁的「仅解锁」，接入远程启动和临停的官方确认，并避开大众安徽悬浮头像对快捷按钮的遮挡。本轮实车测试了除 12V 电源和电池预热外的 12 项，逐项结果见 `docs/vehicle-adapters.md`。

2.3.3 缩短了大众安徽车控按键从点击到投递官方触控的时间。车况刷新会给待执行的车控让路，极速升降温会优先使用可见的官方空调卡片。车锁的解锁方向使用官方「解锁启动」选项，时间和星期取消返回系统背屏的点击动作。

2.3.2 在同一台小米 17 Pro Max 上实测了大众安徽车锁。分别在解锁和上锁前将官方 App 切回主屏，背屏均成功接回官方车辆页，收到对应回执并确认锁状态。测试结束后车辆恢复锁闭。背屏按钮图案放大，原有四个触控区域保留。

2.3.1 已在小米 17 Pro Max 真机验证主屏、两页背屏按钮、车况同步和应用卡入口。移除驭屏背屏任务后，约 3 秒自动建立新任务并恢复 402 km、90% 的官方读数。14 个快捷项均与官方车辆页的快捷车控编辑目录核对，新增项的车辆执行结果仍需实车验证。

2.3.0 已在同一台小米 17 Pro Max（HyperOS 4.0.10.0.XPBCNXM）验证：`CardEntry` 冷启动可拉起 `Panel` 并自动进入背屏车控，已运行会话中从背屏再次触发也能正常回到车控；应用卡包可在系统应用卡详情页被正确解析和预览（标题、描述、图标、预览图）。测试机未 root，系统在点击「添加」时返回 `insertAppWidget result=-7`，因此没有向测试机的 `appInfo.json` 写入条目，原有「海豹鼓手」卡片保持不变。应用卡落盘需 root 或官方上架，详见 `docs/app-card.md`。

- 已通过背屏验证解锁、上锁、车窗通风、车窗关闭、鸣笛、闪灯、空调开启，均收到官方成功结果。
- 实测空调暖风橙色、极速降温蓝色，并将空调恢复为关闭、目标温度 24℃。动态定位修复后已复测空调启动及暖风颜色。
- 后备箱正常呈现官方安全确认并提交操作，官方未返回明确的开启成功结果，随后读取状态为关闭。
- 充电管理已通过原车页面定位，当前车辆未提供充电启停控件，实际充电操作需要车辆接入充电桩后验证。

其他品牌的车控卡片适配仍需各品牌实车验证。
