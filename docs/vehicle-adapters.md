# 控车卡片与自定义按钮

驭屏读取所选品牌官方 App 的 AppWidgetProvider 与 RemoteViews，根据卡片实际图标、标签及可点击控件匹配控车动作，并保留原有确认/PIN 流程。

## 大众安徽 1.28.0

支持用户提供的官方 APK 中的 `OneAppWidgetMidProvider`、`OneAppWidgetBigProvider`。对中号、大号和无后缀布局读取当前有效的控件。

常见控件包括 `ll_function[_2..4]`、`bt_update[_2..4]`、`tv_update[_2..4]`、`tv_veh_last_miles`、`tv_veh_last_charge`、`tv_update_time`。不同布局可能追加后缀。

`VwWidgetAdapter.java` 负责卡片数据和控制按钮。当已登录的官方卡片返回空数据时，`VwLiveBridge.java` 通过 Shizuku 已授权的后台界面读取官方车辆页当前可见的续航、电量和动作可用状态，`VwLiveCommand.java` 匹配实际官方控件。只有官方可用的控件才能接收用户确认后的操作。

`ControlPager.java` 将官方动作匹配到两页共八个用户可配置快捷位置。默认第一页是车锁、后备箱、寻车、空调，左右滑动切换。点击续航、电量区域可刷新。不可用图标保持低亮度。

## 车辆图片

与众 07 背屏当前使用用户提供的暗绿光侧面图 `app/assets/unyx07-side.png`，背景延伸到完整背屏，包括摄像头区域。

原官方车型图仍保留在 `app/assets/unyx07-official.png`。

- [大众安徽与众 07](https://www.id.unyx.com/unyx07)
- [官方车型配置页](https://www.id.unyx.com/configurations/UNYX07)

## 实机验证

小米 17 Pro Max 上已验证 2.2.4 读取大众安徽官方车辆页的实时续航和电量。测试时车锁、后备箱、寻车等动作处于官方不可用状态，空调可用。测试未实际执行控车命令。其他品牌需结合相应官方 App 和实车验证。
