# Claude Code plugins and Mods

[简体中文](#简体中文) · [User guide](USAGE.md#english)

Install [Claude Code CLI](https://code.claude.com/docs/en/setup) 2.1.287 or later. ClaudeFonts looks in `~/.local/bin`, Homebrew, `/usr/local/bin` and `PATH`. Set `CLAUDEFONT_CLAUDE_CLI` at launch for a custom installation.

## Find a plugin

**Discover** combines four marketplaces. The release includes metadata and [license notices](../gui/Resources/mods-sources-NOTICE.txt). The CLI downloads plugin code only when you install it.

| Marketplace | Bundled entries | License |
| --- | ---: | --- |
| [ClaudeMods](https://github.com/omarcevi/claudemods) | 56 | CC0 1.0 |
| [Awesome Mods](https://github.com/whyashthakker/awesome-claude-code-mods) | 70 | MIT |
| [Hamza's Mods](https://github.com/hamzafer/claude-code-mods) | 25 | MIT |
| [T-AI-Labs](https://github.com/T-AI-Labs/claude-code-mods) | 5 | MIT |

Search by name, author or feature. Filter by source, category and installation status. The same plugin can appear in multiple marketplaces. Check the full `name@marketplace` and review the source before installing community code.

**Refresh catalog** keeps cached entries for sources that fail. **Refresh metrics** checks up to 40 repositories at a time and reuses results for one hour. Stars and push dates describe repositories. Detail views count opens on this Mac only.

## Check for updates

In **Installed**, choose **Check for updates** on a plugin or **Check all for updates** to check eligible user installations. ClaudeFonts reads registered marketplace manifests and plugin metadata from GitHub. It compares numeric versions and, for supported commit-based installs, checks the revision and commit history.

- **Update** shows the newer version or revision. **Up to date** means the versions match.
- **Version unknown** means the source, version or network response could not establish an upgrade. This can happen with local directories and custom sources.
- **Update all** queues confirmed upgrades and keeps actions you already selected. Review the queue before choosing **Apply selected changes**.

## Apply and verify

The CLI manages the current user's Claude Code configuration across terminal and local Desktop Code sessions. Changing the Claude target for fonts leaves this scope unchanged. Other installation scopes are read-only.

**Repositories** accepts `owner/repo` or a GitHub HTTPS URL. Adding a repository registers it immediately. Browsing leaves the registry unchanged. Applying an install can register its source after checking the marketplace identity.

Actions run in order. An update refreshes its marketplace first. Uninstall keeps plugin data. If an action fails, the queue stops and completed changes remain. Run `/reload-plugins` or reopen your Code session to check the result. **Also apply styles** runs the separate backup and signing process after the plugin changes.

## 简体中文

需要 Claude Code 官方 CLI 2.1.287 或更新版本。自定义安装位置可以通过 `CLAUDEFONT_CLAUDE_CLI` 指定。

**发现**汇集上表中的四个市场。可以按名称、作者或功能搜索，再按来源、分类和安装状态筛选。不同市场可能提供同名插件，安装前请核对 `名称@市场` 并查看源码。刷新失败时会保留对应来源的缓存。仓库星标和推送日期反映整个仓库的状态，本机浏览次数只统计当前 Mac 打开详情的次数。

**已安装**支持逐项检查和「检查全部更新」。ClaudeFonts 从 GitHub 读取市场与插件清单，比对版本号或可核验的提交记录。确认有新版时显示「更新」和目标版本，版本一致时显示「已是最新」。本地来源、无法比较的版本或请求失败时显示「版本未知」。

**全部更新**将确认有新版的插件加入待处理列表，保留已经选定的其他操作。检查列表后点击「应用所选更改」。更新前会刷新对应市场，卸载时保留插件数据。遇到失败时队列停止，已完成的操作仍然生效。在 Code 会话中运行 `/reload-plugins` 或重新打开会话检查结果。

**仓库**支持 `owner/repo` 和 GitHub HTTPS 地址。点击添加后立即注册市场，浏览目录不会注册。安装时可能需要注册对应来源。插件操作使用当前用户的 Claude Code 配置，终端与桌面版的本地 Code 会话共享这些设置。其他安装范围仅供查看。勾选「同时应用样式」后，插件操作完成才会备份并签名所选 Claude 应用。
