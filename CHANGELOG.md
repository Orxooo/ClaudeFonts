# ClaudeFonts changelog

[Latest release](https://github.com/Orxooo/ClaudeFonts/releases/latest) · [English guide](docs/USAGE.md#english) · [简体中文](docs/README.zh-CN.md)

## [1.3.0](https://github.com/Orxooo/ClaudeFonts/releases/tag/v1.3.0) · 2026-12-22

- CC#Skin is now **ClaudeFonts**. Download this upgrade manually. Your existing settings, themes, backups and CLI command stay in place.
- The floating sidebar collapses to icons. The title bar, settings panels and dialogs share a gray, white and violet palette.
- Check installed plugins individually or together. Only confirmed upgrades offer an update. Review the queue before applying changes.
- Overview distinguishes pending styles from changes to the Claude app. Unsupported terminal settings can be reset without losing other font choices.

<details>
<summary>简体中文</summary>

- CC#Skin 更名为 **ClaudeFonts**。本次升级请手动下载，保留原有设置、主题、备份与命令行入口。
- 浅灰、白色和紫色组成新版界面。侧边栏可以折叠为图标，标题栏、设置面板与弹窗采用统一的悬浮圆角布局。
- 可以逐项或批量检查插件版本。只有确认存在新版时才显示「更新」，应用前可以检查待处理列表。
- 「概览」区分样式待应用和 Claude 应用变化。终端不兼容时，可以单独恢复终端默认设置。

</details>

## [1.2.3](https://github.com/Orxooo/ClaudeFonts/releases/tag/v1.2.3) · 2026-12-10

- Fix startup after applying settings to Claude 18.57950.2. The local signature omits the vendor’s associated-domains entitlement. Restoring Claude recovers its original signature and entitlements.
- Apply the selected fonts to the sidebar, composer, and buttons after signing in to Claude. Reapply saved settings after updating from the earlier build.
- Support Electron frameworks containing both arm64 and x86_64. Update the enabled ASAR digest in each architecture.
- Load the font list in the background and queue operations that share a target. Use the Logs page to remove older backups that restoration no longer uses.

<details>
<summary>简体中文</summary>

- 修复 Claude 18.57950.2 应用设置后无法启动的问题。本地签名会移除原厂关联域名权限，完整还原会恢复原厂签名及其权限。
- 修复登录 Claude 后侧栏、输入框和按钮仍使用系统字体的问题。已安装旧构建的用户更新后需重新应用设置。
- 支持同时包含 arm64 和 x86_64 的 Electron 框架，更新每个架构内已启用的 ASAR 摘要。
- 字体列表在后台加载。目标正在处理其他操作时，状态检查和应用设置会等待。旧版备份可在「日志」页按还原用途清理。

</details>

## [1.2.2](https://github.com/Orxooo/ClaudeFonts/releases/tag/v1.2.2) · 2026-12-03

- Fix building the source with Xcode 26: the long string concatenation behind each Mods row footnote exceeded the type-checker limit. The footnote is now built in parts, with unchanged text.
- GitHub Actions builds the client on the macos-26 runner (default Xcode 26.6) and runs the engine, framework integrity, theme, style generation and Mods checks. Startup checks now run locally only.
- The injected script is unchanged from 1.2.1. Upgrading from 1.2.1 needs no reapply; when upgrading from an earlier version, apply again when prompted.

<details>
<summary>简体中文</summary>

- 修复源码在 Xcode 26 上无法编译的问题：Mods 列表脚注的长字符串拼接超出了类型推断时限，现改为分段生成，显示内容不变。
- GitHub Actions 在 macos-26 runner（默认 Xcode 26.6）上构建客户端，并运行引擎、框架摘要、主题、样式生成与 Mods 检查；启动检查改为只在本地运行。
- 注入脚本与 1.2.1 相同。从 1.2.1 升级无需重新应用设置；从更早版本升级时，按提示重新应用一次。

</details>

## [1.2.1](https://github.com/Orxooo/ClaudeFonts/releases/tag/v1.2.1) · 2026-12-03

- The injected script handles only newly added nodes instead of rescanning the page and toggling its stylesheet on every change. On a synthetic page with about 39,000 elements, the extra cost per streamed update fell from about 11.9 ms to 0.16 ms. Targets with an earlier script show pending changes; apply again to update them.
- Prefix the injected script with a semicolon so it remains a separate statement after any preload ending.
- Fix guaranteed apply failures when Claude or the data directory is under `/tmp` or `/var`; process checks recognize both path spellings.
- Read signing entitlements with `codesign --xml` instead of the deprecated `:-` form.
- The docs and the apply confirmation explain that re-signing can stop Claude's built-in updates; restore before updating Claude.
- Keep the version in `shared/Version.swift`, split the workspace UI into per-page files, use one `l()` helper for inline bilingual copy, add GitHub Actions checks and remove an unused legacy icon.

<details>
<summary>简体中文</summary>

- 注入脚本只处理新增节点，不再在每次页面变化时重新扫描整页、反复停用样式表。合成页面约 3.9 万个元素时，流式输出每次更新的额外耗时从约 11.9 ms 降到约 0.16 ms。已应用旧版脚本的目标会显示为待应用，重新应用后生效。
- 注入脚本前加分号，原 preload 末尾缺少分号时也能保持独立语句。
- 修复 Claude 或数据目录位于 `/tmp`、`/var` 时应用必定失败的问题；进程检测同时识别两种路径写法。
- 读取签名权限改用 `codesign --xml`，替换已被标记弃用的 `:-` 写法。
- 文档和应用确认框说明：重新签名后 Claude 自带的自动更新可能失效，更新 Claude 前请先还原。
- 版本号集中到 `shared/Version.swift`；工作区界面按页面拆分文件，中英文内联文案统一使用 `l()`；新增 GitHub Actions 检查，移除未使用的旧图标。

</details>

## [1.2.0](https://github.com/Orxooo/ClaudeFonts/releases/tag/v1.2.0) · 2026-10-31

- Support terminal fonts and scaling in Claude 4.4212.0's `ion-dist.asar` resources.
- Synchronize archive hashes and the enabled Electron 41+ framework integrity digest without disabling integrity validation.
- Sign affected Electron dependencies and Helpers with a consistent Apple certificate, preserving Helper entitlements and library validation. These targets require a local signing certificate.
- Separate write-access probing from style compatibility, fix misleading permission failures, and explain blocked application with a terminal-default reset action.
- Preserve complete backups, failed-startup rollback and exact vendor-signature restoration. Terminal scaling at 105%, startup and full restoration were verified on an independent Claude copy; actual session appearance still needs confirmation.

<details>
<summary>简体中文</summary>

- 适配 Claude 4.4212.0 的 `ion-dist.asar` 终端资源，恢复终端字体与字号修改。
- 支持 Electron 41+ 启用的框架完整性摘要，同步归档哈希与摘要，保持完整性校验开启。
- 使用同一 Apple 签名身份签署受影响的 Electron 依赖与 Helper，保留 Helper 权限和库验证设置；这类目标需要本机可用的签名证书。
- 权限检测独立于样式兼容性判断，修复“未能确认权限”的误报，补充阻止应用的具体原因和终端默认值恢复入口。
- 保留完整备份、启动失败自动回滚和原厂签名还原。独立 Claude 副本验证了终端 105% 设置、启动与完整还原；真实会话中的显示效果仍需确认。

</details>

## [1.1.0](https://github.com/Orxooo/ClaudeFonts/releases/tag/v1.1.0) · 2026-10-26

- Rename the app to CC#Skin and replace its icon.
- Add Mods management with 156 entries across four sources and custom repositories.
- Filter by source, category and installation status; sort by stars, updates or local views.
- Queue plugin installs, enable/disable, updates and removal.
- Align sidebar labels and filter controls; update repository and download links.
- Fix built-in terminal scaling: 110% and other scales now apply to both the loading placeholder and live terminal while keeping the vendor font and zoom logic.
- Extend the selected background to the composer surround, scroll fades, sidebar and plugin code panels in light and dark modes.

<details>
<summary>简体中文</summary>

- 应用更名为 CC#Skin，换用新图标。
- 新增 Mods 管理：4 个来源、156 项目录，可添加自己的仓库。
- 支持来源、分类和安装状态筛选，以及 Stars、更新日期和本机浏览排序。
- 支持插件安装、启停、更新和卸载，选好后统一应用。
- 调整筛选下拉与侧栏对齐，更新仓库和下载链接。
- 修复内置终端缩放：110% 等比例在占位与实时终端中一致生效，保留原字体与缩放逻辑。
- 扩展背景色覆盖：输入框周围、滚动渐隐、侧栏和插件代码面板跟随所选背景，明暗模式一致。

</details>

## [1.0.0](https://github.com/Orxooo/ClaudeFonts/releases/tag/v1.0.0) · 2026-10-02

- Initial release with fonts, typography, colors and themes.
- Test copies, backup/restore, logs and release checks.
- Fix local font loading, startup after signing and test-copy execution.

<details>
<summary>简体中文</summary>

- 首个正式版本，支持字体、排版、配色与主题管理。
- 提供测试副本、备份还原、日志和更新检查。
- 修复本地字体加载、重新签名后的启动和测试副本问题。

</details>
