# 背屏应用卡入口

驭屏 2.3.0 增加了「驭屏车控」背屏应用卡入口。应用卡包不改动车控界面，它是一张 MAML 页面：在系统背屏应用卡列表中显示为独立条目，点击（或卡片加载）后通过导出的 `CardEntry` 回到现有的完整车控界面。

## 组成

| 部分 | 位置 | 作用 |
| --- | --- | --- |
| 应用卡包 | `appcard/`、`releases/DriveDeck-AppCard-1.0.0.zip` | 预览、图标、description/meta 与 MAML 卡片 |
| 卡片入口 Activity | `src/main/java/com/drivedeck/rear/CardEntry.java` | 接收 `com.drivedeck.app.action.OPEN_REAR` |
| 安装脚本（需 root） | `scripts/install_app_card_root.ps1` | 写入卡片目录、合并 `appInfo.json` 并重启背屏中心 |
| 构建 | `scripts/make_appcard_art.py`、`scripts/build_app_card.py` | 生成图片并打包 ZIP/MRC/appInfo 片段 |

`CardEntry` 的处理顺序：

1. 当前进程已有 `Panel.active` 且 Shizuku 已授权：直接调用其 `start()`，让 `Screen` 回到背屏。
2. 否则在主显示屏 0 打开 `Panel`。`Panel` 冷启动原本就会执行 `autoProject()`，由 Shizuku 完成后台投屏，背屏 `Screen` 随之出现。
3. 无论哪种分支，入口 Activity 都立即 `finish()`，不常驻、不显示界面。

应用卡包中的 `manifest.xml` 有两处相同的 `IntentCommand`：

- `ExternalCommands` 的 `init`：展开卡片即自动进入；
- 卡片上的「进入车控 ›」按钮（`up` 触发）：宿主若没有执行 `init`，仍可手动进入。

两处都只调用本地显式组件 `com.drivedeck.app/com.drivedeck.rear.CardEntry`，不依赖广播、root 或无障碍。

## 包结构

```text
DriveDeck-AppCard-1.0.0.zip
├── rearscreen                         MAML ZIP（manifest.xml + assets/）
├── description.xml                    应用卡元数据（title / appName / resourceType=rearscreen）
├── meta.json                          主题商店格式元数据
├── app/app_icon.png                   应用卡列表图标
├── app/app_icon_dark.png
├── preview/preview_rearscreen_popsicle_0.jpg
└── preview/preview_rearscreen_popsicle_dark_0.jpg
```

固定资源 ID：`bs_drivedeck_0000000000000001`。对应的系统目录是：

```text
/data/system/theme_magic/users/0/back_screen_card/bs_drivedeck_0000000000000001/
```

对应的 `appInfo.json` 条目由构建脚本写入 `releases/DriveDeck-AppCard-1.0.0.appinfo.json`，包含 `resId`、JSON 字符串形式的 `appName`、`mtzPath`、图标/预览绝对路径以及 `appCardType: 1`、`isPreset: false`。

## 构建

```powershell
# 仅修改图片时才需要先运行（依赖 Pillow）
python .\scripts\make_appcard_art.py
python .\scripts\build_app_card.py
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\build.ps1 `
  -SdkRoot 'D:\dev\android-sdk' -ApktoolJar 'D:\dev\apktool\apktool.jar' `
  -Keystore 'D:\dev\drivedeck-signing\drivedeck.p12' -KeyAlias 'drivedeck' `
  -PasswordFile 'D:\dev\drivedeck-signing\signing-password.txt'
```

输出：`releases/DriveDeck-2.3.0.apk`、`releases/DriveDeck-AppCard-1.0.0.zip`（安装包）、`releases/DriveDeck-AppCard-1.0.0.mrc`（裸 MAML ZIP）、`releases/DriveDeck-AppCard-1.0.0.appinfo.json`（root 安装用注册片段）。

## 安装

### 前置条件

- 先安装 `releases/DriveDeck-2.3.0.apk`。
- 打开一次驭屏，完成 Shizuku 授权，并在主屏点过「启动背屏」（`setupDone` 已写入）。之后卡片入口才能在手机关屏/重启后自动拉起背屏车控。
- **普通 APK 无法直接把条目写入系统应用卡列表**。下面两种安装方式二选一。

### 方式 A：已 root 的设备（可立即安装）

在项目根目录运行：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\install_app_card_root.ps1
```

脚本会先用 `su -c id` 确认 root，备份现有 `appInfo.json` 到 `releases/appInfo-before-card-<时间>.json`，再复制卡片资源、只新增/替换本卡这一条记录，并 `force-stop com.xiaomi.subscreencenter`。重新打开背屏应用列表（或重启手机）即可看到「驭屏车控」。卸载可使用 `-Remove`。

手动安装等价步骤：将 `DriveDeck-AppCard-1.0.0.zip` 解压到上面的固定资源目录（通知 `rearscreen` 是文件），把 `DriveDeck-AppCard-1.0.0.appinfo.json` 的条目合并进 `/data/system/theme_magic/users/0/subscreencenter/config/appInfo.json` 的 JSON 数组（保持其他条目不变），然后重启 `com.xiaomi.subscreencenter` 或手机。

### 方式 B：发布到小米主题商店 / 应用卡中心

`DriveDeck-AppCard-1.0.0.zip` 内的 `description.xml`、`meta.json`、`app/`、`preview/` 和 `rearscreen` 已按系统已安装应用卡的结构准备，可作为向小米提交/上架的素材。是否能上架以及审核周期由小米决定；本项目没有绕过系统商店审核的通道。

## 本次真机验证（小米 17 Pro Max，HyperOS 4.0.10.0.XPBCNXM，Android 17）

- 已构建、签名并覆盖安装 `DriveDeck 2.3.0`（versionCode 128），原有车辆绑定和界面保留。
- 冷启动执行 `CardEntry` 后，`Panel` 自动投屏，背屏 `Screen` 成功显示车况界面；当前测试机返回 404 km、91%。
- 在 `Panel` 与 `Screen` 已运行的情况下，从逻辑背屏显示 1 再次启动 `CardEntry` 无崩溃，仍停留在车控界面。
- 使用系统的 `BackScreenDetailActivity`（`extra_entry_source=source_my_card`）加载了本卡包：标题「驭屏车控」、描述、预览、图标均正确显示，并能点到「添加」。
- **当前测试机没有 root。点击「添加」时，系统返回 `insertAppWidget result=-7`（`LauncherDataManager` 认为卡片路径无效）。原因是该导入路径只引用暂存目录，而背屏中心与智能助理的沙箱不同；本卡不是系统内置/AI 生成卡，不能写入 `/data/system/theme_magic/...`。因此本次没有修改测试机的 `appInfo.json`，原有「海豹鼓手」卡片保持不变。**

## 边界

- 这是对 HyperOS 4 背屏应用卡结构的非官方适配；系统更新可能改变 `appInfo.json`、资源目录或字段含义。
- 应用卡只负责「进入」车控，不复制车况数据。车况和控车动作仍由现有官方 App/小组件、Shizuku 和 `Panel/Screen` 完成。
- 卡片按钮或 `init` 无法绕开 Shizuku 授权；未授权时会回到驭屏主屏，由用户完成授权。
- 应用卡包依赖当前已安装的 `com.drivedeck.app`；卸载驭屏后点击卡片无法进入。
