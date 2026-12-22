# ClaudeFonts

在 Mac 上调整 Claude 桌面版的字体、排版与配色，也可以管理 Claude Code 插件和 Mods。

[下载 macOS 版](https://github.com/Orxooo/ClaudeFonts/releases/latest/download/ClaudeFonts-macOS-arm64.zip) · [English](../README.md) · [更新记录](../CHANGELOG.md) · [使用指南](USAGE.md)

适用于搭载 Apple Silicon 的 Mac，要求 macOS 26 或更新版本。

![字体和阅读排版设置](assets/fonts.png)

## 调整阅读体验

- **字体与排版**　中英文可以分别选用字体，也可以调整界面字号、行距、段落间距与阅读宽度。
- **代码**　统一设置等宽字体，或者为代码块、差异视图、编辑器和兼容的终端分别设置字体与字号。
- **主题**　选择浅色背景和深色配色方案，保存常用组合，通过 JSON 文件分享。

[代码设置截图](assets/code.png) · [配色设置截图](assets/background.png)

## 安装与使用

1. 下载并解压安装包，将 **ClaudeFonts.app** 移入「应用程序」。发行包使用 Apple 开发证书签名，未经 Apple 公证。[查看校验与首次启动说明](USAGE.md)
2. 在「概览」选择目标应用，点击「检测权限」。初次使用时可以建立配置独立的测试副本。
3. 预览设置，完全退出选中的 Claude，点击「应用设置」。首次修改前，ClaudeFonts 会备份完整的原版应用。

**更新 Claude 前**，请退出 Claude，在「更多操作」中选择「还原应用」。应用样式时需要重新签名，可能影响 Claude 自动更新和部分网页唤起链接。部分 Claude 版本还需要本机具备 Apple Development 或 Developer ID Application 证书。[查看兼容性说明](USAGE.md#兼容性与更新)

**从 CC#Skin 升级**时，请先退出旧版，手动下载并安装 ClaudeFonts。原有设置、主题和备份可以继续使用，命令行工具仍叫 `claudefont`。

## 管理 Claude Code 插件

此功能需要 [Claude Code 官方 CLI](https://code.claude.com/docs/en/setup) 2.1.287 或更新版本。在「Mods → 已安装」选择「检查全部更新」。只有确认存在新版的条目才显示「更新」。点击「全部更新」会加入待处理列表，确认后点击「应用所选更改」执行。

社区插件会在本机执行代码，安装前请查看源码。[插件目录与版本检查](MODS.md#简体中文) · [界面截图](assets/mods.png)

## 项目资料

[构建与命令行](DEVELOPMENT.md) · [架构](ARCHITECTURE.md) · [验证记录](VERIFICATION.md) · [参与开发](../.github/CONTRIBUTING.md) · [反馈问题](https://github.com/Orxooo/ClaudeFonts/issues/new/choose)

ClaudeFonts 由 Orxooo 独立开发，与 Anthropic 无隶属关系。[许可证](../LICENSE) · [第三方声明](../NOTICE)
