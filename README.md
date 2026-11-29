<div align="center">

# 📱 MyYaris · iOS

**用 iPhone 随时掌控你的 Yaris 车况、停车位置、行程足迹与车载音乐**

3D 车辆主页 · 30 天油量趋势 · 停车找车小地图 · 主屏幕小组件 · Apple Maps 行程回放 · 一键发车导航

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-v0.5.41-000000?logo=apple&logoColor=white)
![SwiftUI](https://img.shields.io/badge/WidgetKit-SwiftUI-F05138?logo=swift&logoColor=white)

[项目总览](https://github.com/JamesXiaoMo/MyYaris) · [后端服务](https://github.com/JamesXiaoMo/MyYaris-Backend)

</div>

---

MyYaris-iOS 是 MyYaris 系统的 Flutter iPhone 客户端（附带原生 SwiftUI `WidgetKit` 主屏幕小组件），通过 HTTPS / WebSocket 连接自行部署的 [MyYaris-Backend](https://github.com/JamesXiaoMo/MyYaris-Backend)，实现远程发车导航、实时车况与油量趋势查看、停车定位找车、行程回放以及车载音乐双向播控。

---

## 页面与核心能力

| 模块 | 当前能力 |
| --- | --- |
| **首页** | 可水平交互旋转的 3D 红色 Yaris 车辆卡片；**大圆环油量与续航卡片**（剩余油量 % / 升数 / 预估续航 / 参考油耗，点入直达近 30 天油量变化曲线）；**全出血 `MKMapSnapshotter` 上次停车位置地图卡片**（一键拉起 Google Maps 步行找车）；车机音乐实时封面与播控卡片。 |
| **车况与 OBD 数据** | 完整展示燃油里程、12V 蓄电池、混动高压电池与发动机传感数据；支持交互式历史趋势图，其中 **剩余油量支持近 30 天中位数平滑趋势**（自动过滤液面晃动），可手指拖动查看任意时刻数值。 |
| **行驶与收藏** | 支持坐标、Google Plus Code 与地图分享链接解析并一键发送至车机 CAR NAVITIME；支持分组维护常用收藏地址（同时供车机 AI 语音优先检索）。 |
| **行程与足迹** | 基于 Apple Maps 的历史行程路线回放（自动过滤冷启动粗定位速度毛刺）、顶部汽车图钉进度拖动、累计足迹地图与行程分享海报生成。 |
| **音乐** | 在线搜歌、「我喜欢的音乐」分页浏览与同步、远程控制车机内置播放器（播放/暂停/切歌/进度/音量/循环与心动模式）。 |
| **主屏幕小组件** | 内置 `MyYarisWidgets`（`FuelRangeWidget` 油量与续航、`ParkingLocationWidget` 上次停车位置），应用启动与切回前台时自动刷新小组件时间线。 |

---

## 本地开发与真机构建

### 环境要求
- macOS + Xcode + iOS SDK
- Flutter SDK（Dart `^3.12.2`）

### 静态检查与测试

```bash
flutter pub get
flutter analyze
flutter test
```

### 调试运行与构建

```bash
# 运行（可选开发默认后端地址，仅占位示例，请替换为自己的 HTTPS 后端）
flutter run --dart-define=MY_YARIS_BACKEND=https://backend.example.invalid

# 生成无签名 Release 工程并在 Xcode 中签名安装
flutter build ios --release --no-codesign
open ios/Runner.xcworkspace
```

### 主屏幕小组件（`MyYarisWidgets`）编译期配置
`MyYarisWidgets` 扩展在系统后台独立拉取车况与停车位置，需在 `xcodebuild` 或本地未跟踪的签名配置中传入你自己的有效 HTTPS 后端地址与设备只读令牌（请勿写入公开源码）：

```bash
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner -configuration Release \
  -destination "id=<YOUR_DEVICE_UDID>" \
  -allowProvisioningUpdates \
  MYYARIS_BACKEND_URL="https://your-backend.example.com" \
  MYYARIS_API_TOKEN="<YOUR_DEVICE_TOKEN>" \
  build
```

> 免费个人 Apple Developer 签名有效期为 **7 天**，到期前需重新签名安装；真机首次安装需在 iPhone「设置 → 通用 → VPN 与设备管理」中信任开发者证书并开启开发者模式。

---

## 隐私边界与仓库维护

- 源码不内置任何真实后端域名、私网 IP、账户凭据、设备令牌、Apple 开发团队 ID 或私人截图；运行配置保存在 iOS Keychain 与本地忽略文件中。
- 真机验收截图与日志只保存在被 `.gitignore` 忽略的 `private/` 或 `build/` 目录。
- 更多设计与验证文档见 [docs/](docs/)；后端接口契约以 [MyYaris-Backend](https://github.com/JamesXiaoMo/MyYaris-Backend) 为准。
