<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/header-dark.svg">
  <img src="docs/assets/header-light.svg" alt="ClaudeFonts" width="100%">
</picture>

<p align="center">Choose the fonts you read and code with in Claude Desktop. Manage Claude Code plugins and Mods from the same Mac app.</p>

<p align="center">
  <a href="https://github.com/Orxooo/ClaudeFonts/releases/latest/download/ClaudeFonts-macOS-arm64.zip"><strong>Download for Mac</strong></a> ·
  <a href="docs/README.zh-CN.md">简体中文</a> ·
  <a href="CHANGELOG.md">What's new</a> ·
  <a href="docs/USAGE.md#english">User guide</a>
</p>
<p align="center"><sub>Apple Silicon · macOS 26 or later · GPL-3.0-only</sub></p>

![Font previews and reading controls in ClaudeFonts](docs/assets/fonts.png)

## Make Claude easier to read

- **Text and layout** — Pick separate Chinese and English fonts. Adjust the interface scale, line height, paragraph spacing and reading width.
- **Code** — Set a shared monospace font or tune code blocks, diffs, the editor and supported terminals independently.
- **Themes** — Choose a light background and a dark palette. Save combinations and share them as JSON.

<details>
<summary>Preview code and color settings</summary>

![Code settings](docs/assets/code.png)
![Light and dark colors](docs/assets/background.png)
</details>

## Get started

1. [Download the ZIP](https://github.com/Orxooo/ClaudeFonts/releases/latest/download/ClaudeFonts-macOS-arm64.zip), extract it and move **ClaudeFonts.app** to Applications. The app is signed with an Apple Development certificate and is not notarized. [Verify the download](docs/USAGE.md#installation-and-checksums).
2. In **Overview**, select Claude and choose **Check access**. You can try a test copy with a separate profile first.
3. Preview your settings, quit the selected Claude app, then choose **Apply changes**. ClaudeFonts backs up the original app before the first change.

**Before updating Claude**, quit it and choose **More actions → Restore app**. Applying styles re-signs Claude, which can interrupt built-in updates and some links that open the app. Some Claude versions also require a local Apple Development or Developer ID Application certificate. [Compatibility and updates](docs/USAGE.md#compatibility-and-updates)

**Upgrading from CC#Skin?** Quit the old app and download ClaudeFonts manually once. Your settings, themes and backups stay in place. The command-line tool is still called `claudefont`.

## Manage Claude Code plugins

Install [Claude Code CLI](https://code.claude.com/docs/en/setup) 2.1.287 or later for this feature. In **Mods → Installed**, choose **Check all for updates**. Only confirmed upgrades get an **Update** button. **Update all** queues the changes for review. Choose **Apply selected changes** to run them.

Plugins run code on your Mac. Review their source before installing. [Learn how the catalog and version checks work](docs/MODS.md).

<details>
<summary>Preview the Mods catalog</summary>

![Search and filter Claude Code plugins](docs/assets/mods.png)
</details>

## Project

[Build and CLI](docs/DEVELOPMENT.md#english) · [Architecture](docs/ARCHITECTURE.md) · [Verification](docs/VERIFICATION.md) · [Contributing](.github/CONTRIBUTING.md) · [Report an issue](https://github.com/Orxooo/ClaudeFonts/issues/new/choose)

ClaudeFonts is an independent project by Orxooo, unaffiliated with Anthropic. [License](LICENSE) · [Third-party notices](NOTICE)
