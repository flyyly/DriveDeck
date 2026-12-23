# 车型适配说明

车控组件由官方 App 的 `AppWidgetProvider` 提供。车型枚举与投屏参数保存在 `app/assets/linx-presets.json`，各品牌的卡片字段、控车槽位和图片映射由原有底层 `CarWidget*` 类读取，新适配在 `DriveDeckUi.java` 中扩展这些映射。

## 大众安徽（1.28.0）

应用包名为 `com.dssomobile.oneApp`，参考安装包版本号 353020240。中号及大号官方卡片分别通过 `OneAppWidgetMidProvider`、`OneAppWidgetBigProvider` 提供。

| 映射 | 中号卡片控件 ID | 大号卡片控件 ID |
| --- | --- | --- |
| 剩余续航 | `tv_veh_last_miles_mid` | `tv_veh_last_miles_big` |
| 电量 | `tv_veh_last_charge_mid` | `tv_veh_last_charge_big` |
| 更新时间 | `tv_update_time_mid` | `tv_update_time_big` |
| 车图 | `iv_app_vehicle_picture_mid` | `iv_app_vehicle_picture_big` |
| 控车 | `ll_function[_2..4]_mid` | `ll_function[_2..4]_big` |
| 刷新 | `frame_notify_refresh_mid` / `rl_notify_refresh_mid` | `frame_notify_refresh_big` / `rl_notify_refresh_big` |

部分 ID 系列卡片变体使用不带 `_mid` / `_big` 后缀的控车和车图 ID，已增加对应识别。控车动作以当前显示的官方卡片图标和可点击控件为准，实际功能随车辆及官方 App 版本而变。没有公开可用卡片动作的功能仍走原车页面投屏入口。

## 新增品牌

1. 在车型预设中加入品牌的真实包名及投屏裁剪配置。
2. 检查品牌官方 AppWidgetProvider、布局和资源 ID，在 `DriveDeckUi.widgetProfiles`、`widgetSlots`、`widgetPhotos`、`widgetActions` 中加入对应映射。
3. 保留官方 App 登录、车辆绑定及原有 PIN/二次确认。读取当前展示的控件后再向官方卡片派发动作。
4. 使用真实设备核验已登录/未登录、卡片切换、失去授权、动作确认、车况陈旧及按钮禁用状态。

新增 UI 的入口由 `Panel.smali`（主屏）与 `StaticView.smali`（背屏）调用，`scripts/build.ps1` 将 Java 编译为 DEX 后合并到可重建 APKtool 工程。官方 APK 仅用于静态分析，项目不包含官方 APK。
