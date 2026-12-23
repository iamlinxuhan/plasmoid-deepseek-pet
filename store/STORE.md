# KDE Store 发布信息（可直接复制）

本文件集中保存 KDE Store / GitHub Release 更新所需的字段文案、素材顺序和发布检查项。
当前版本：**v1.1.5**（2026-12-23）。

## 基本信息

| 表单项 | 内容 |
| --- | --- |
| Title | DeepSeek 大肥鱼 — KDE Plasma 6 桌宠 |
| Addon ID | `com.github.iamlinxuhan.deepseekpet` |
| Category | Plasma 6 → Applets（桌面小组件） |
| Version | 1.1.5 |
| License | MIT（随包附带 layer-shell-qt，LGPL-3） |
| Homepage | https://github.com/iamlinxuhan/plasmoid-deepseek-pet |
| Source code | https://github.com/iamlinxuhan/plasmoid-deepseek-pet |
| Bug tracker | https://github.com/iamlinxuhan/plasmoid-deepseek-pet/issues |
| Requirements | KDE Plasma 6.0+、Qt 6 WebP 图片插件；Wayland 置顶需要 layer-shell-qt，缺失时自动降级为桌面小组件 |

### 安装包

| 文件 | 动画规格 | 大小 | 适用 |
| --- | --- | --- | --- |
| `dist/deepseek大肥鱼-Full.plasmoid` | 384×216 @ 20fps | 132 MB | 默认 / 商店主文件 / 最佳画质 |
| `dist/deepseek大肥鱼-Standard.plasmoid` | 320×180 @ 15fps | 84 MB | 体积与清晰度平衡 |
| `dist/deepseek大肥鱼-Low.plasmoid` | 256×144 @ 12fps | 48 MB | 小体积 / 低配设备 |

三档功能完全一致（均为 108 段动画），仅动画分辨率与帧率不同。
KDE Store 上传文件建议用 **Full** 或 **Standard**；三档同时放到 GitHub Release 附件。

## 商店文案

### Summary（一句话简介）

一只住在 KDE Plasma 6 桌面上的 DeepSeek 大肥鱼：108 段透明动画，Layer Shell 置顶，全本地运行，不联网、不调用任何模型 API。

### Description（中文，可直接粘贴）

**DeepSeek 大肥鱼** 是一只住在 KDE Plasma 6 桌面上的桌宠：会呼吸、会挥手、会玩魔方、会睡觉，整点会提醒你时间，CPU 或内存紧张时还会冒汗。

**功能特点**

- **108 段透明动画**：待机、伸展、打哈欠、吃东西、节日动作、工作状态等，按权重随机播放。
- **完整互动**：左键点击回应、拖拽跟随、松手甩抛、弹弓发射、睡觉与叫醒。
- **右键菜单**：蓝色浅色圆角面板，按分类点播全部动作，支持走动、报时、睡觉、回原位和设置。
- **Wayland 置顶悬浮窗**：基于 Layer Shell，鱼始终浮在普通窗口之上，透明区域点击穿透；X11 或插件不可用时自动降级为桌面小组件。
- **系统感知**：每 5 秒读取本机 `/proc`，根据 CPU / 内存占用切换动画；整点气泡报时。
- **全本地运行**：不需要 DSH、Node、Python，不调用任何模型 API，不联网。
- **可调配置**：宠物大小、活跃程度、自主走动、散步、报时、音效、走路速度、抛掷力度、重力、初始角落。

**安装**

在「系统设置 → 桌面与壁纸 → 桌面小组件 → 获取新小组件」中搜索「DeepSeek 大肥鱼」，或下载 `.plasmoid` 文件后执行：

```bash
kpackagetool6 -t Plasma/Applet -i deepseek大肥鱼-Full.plasmoid
```

升级已安装版本：

```bash
kpackagetool6 -t Plasma/Applet -u deepseek大肥鱼-Full.plasmoid
```

**兼容性**

- KDE Plasma 6.0+
- 需要 Qt 的 WebP 图片插件（`qt6-image-formats-plugins`，Plasma 桌面通常已自带）
- Wayland 置顶悬浮窗依赖 `layer-shell-qt` 运行时；包内附带 x86_64 QML 插件，其他架构会自动回退到桌面小组件模式

**致谢与协议**

- 代码与动画移植：MIT
- 动画素材与行为参考：[PC2005-cloud/dsh-pet](https://github.com/PC2005-cloud/dsh-pet)、[MerZlin/dsh-pet-indesktop](https://github.com/MerZlin/dsh-pet-indesktop)（MIT）
- 随包附带的 layer-shell-qt QML 插件：LGPL-3

### Description（English，可选）

**DeepSeek Dafeiyu** is a desktop pet living on KDE Plasma 6. She breathes, waves, plays with a Rubik's cube, sleeps, announces the hour, and reacts when CPU or memory usage gets high.

- 108 transparent animations with weighted random playback
- Click reactions, dragging with throw physics, slingshot launch, sleep and wake
- Right-click action menu with categories and blue light rounded card UI
- Layer Shell always-on-top overlay on Wayland with click-through transparent areas; falls back to a normal desktop widget on X11 or when unavailable
- Reads local `/proc` only for CPU / memory reactions; no network, no model API, no Node/Python/DSH dependency
- Configurable size, activity, autonomous walking, hourly chime, sound, walk speed, throw power, gravity and start corner

**Install**

```bash
kpackagetool6 -t Plasma/Applet -i deepseek-dafeiyu-Full.plasmoid
```

**Requirements**: KDE Plasma 6.0+, Qt WebP image plugin, `layer-shell-qt` runtime for the Wayland overlay.

**License**: MIT (bundled layer-shell-qt QML plugin is LGPL-3).

### Tags / Keywords

`KDE Plasma`, `Plasma 6`, `Plasma Applet`, `Desktop Pet`, `桌宠`, `桌面宠物`, `DeepSeek`, `大肥鱼`, `Wayland`, `Layer Shell`, `QML`, `Linux`

## 截图与 Logo

按以下顺序上传到 Gallery，每张 ≤ 5MB：

| 顺序 | 文件 | 尺寸 | 说明 / Caption |
| --- | --- | --- | --- |
| Logo | `store/logo.png` | 256×256 | 鱼头图标 |
| 1 | `store/01-hero.png` | 1600×900 | 主视觉、置顶桌宠与整点报时气泡 |
| 2 | `store/02-animations.png` | 1600×900 | 待机 / 点击回应 / 睡觉动画展示 |
| 3 | `store/03-menu.png` | 1600×900 | 新版蓝色系右键菜单（左侧分类栏 + 两列动作按钮） |

其他发布封面：

- B 站：`store/bilibili-cover.png`（1146×717）
- 抖音：`store/douyin-cover.png`（1080×1920）
- 多比例源图：`store/covers/deepseek-pet-cover-*.png`

## 本版本更新说明（v1.1.5）

```
v1.1.5
- 右键菜单面板改版为浅色圆角蓝色系样式，保留左侧分类栏
- 右侧动作改为两列胶囊按钮，动作数量较多时可滚动浏览
- 顶部标题、关闭按钮与底部快捷操作统一为蓝色系
- 菜单窗口尺寸保持 504×576
```

商店更新时把 Version 改为 `1.1.5`，替换上传的 `.plasmoid`，并同步更新第 3 张截图 `03-menu.png`。

## 发布前检查清单

1. 确认 `package/metadata.json` 的 `Version` 与 `CHANGELOG.md` 已更新。
2. 构建并验证三档包：

   ```bash
   rm -f dist/deepseek大肥鱼-Full.plasmoid
   tools/build.sh
   # Standard / Low 复用已有压缩动画并替换 PetMenuPanel.qml、metadata.json 与更新说明
   ```

3. 检查三个包内 `metadata.json` 版本一致、`PetMenuPanel.qml` 为最新、动画数量为 108。
4. 推送代码与标签（如 `v1.1.5`），在 GitHub Release 上传三档 `.plasmoid`。
5. 在 KDE Store 更新 Description、Version、Changelog、上传文件与 `store/03-menu.png`。
6. 如需同步视频平台，参考 `store/publish.md` 的 B 站 / 抖音文案。
