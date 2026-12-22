// Copyright (C) 2026 Orxooo
// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI
import AppKit

struct WorkspaceAboutView: View {
    @ObservedObject private var copy = Copy.shared
    @AppStorage("autoCheckUpdates") private var autoCheck = true

    var body: some View {
        VStack(alignment: .leading, spacing: 21) {
            HStack(alignment: .center, spacing: 22) {
                Image(nsImage: NSApplication.shared.applicationIconImage)
                    .resizable().frame(width: 76, height: 76)
                VStack(alignment: .leading, spacing: 6) {
                    Text("ClaudeFonts").font(.system(size: 26, weight: .semibold))
                    Text(t("about.version", [
                        "{v}": Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "—",
                        "{b}": Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "—"
                    ]))
                    .font(.system(size: 12, design: .monospaced)).foregroundStyle(.secondary)
                }
                Spacer()
            }
            Text(t("about.tagline"))
                .font(.system(size: 14)).foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 13) {
                aboutPillar("textformat", l("字体", "Fonts"))
                aboutPillar("paintpalette", l("主题", "Themes"))
                aboutPillar("puzzlepiece.extension", "Mods")
            }

            HStack {
                Text(t("about.lang"))
                Spacer()
                WorkspaceDropdown(title: t("about.lang"), selection: $copy.lang, options: [
                    WorkspaceOption(value: Lang.auto, title: t("about.lang.auto")),
                    WorkspaceOption(value: Lang.zh, title: "简体中文"),
                    WorkspaceOption(value: Lang.en, title: "English")
                ]).frame(width: 180)
            }
            Toggle(t("update.auto"), isOn: $autoCheck).toggleStyle(.checkbox)
            UpdateCheckButton()
            Link(l("在 GitHub 查看发布记录", "Release notes on GitHub"), destination: Updater.releases)
                .font(.callout)
            Text(t("about.footer"))
                .font(.system(size: 11.5)).foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(24)
        .floatingCard()
        .padding(14)
        .background(.thinMaterial)
        .background { Color.clear.gesture(WindowDragGesture()) }
        .frame(width: 490)
        .tint(WorkspaceDesign.accent)
        .focusEffectDisabled()
    }

    private func aboutPillar(_ symbol: String, _ title: String) -> some View {
        VStack(spacing: 9) {
            Image(systemName: symbol).font(.system(size: 19))
            Text(title).font(.system(size: 12, weight: .medium))
        }
        .foregroundStyle(WorkspaceDesign.accent)
        .frame(maxWidth: .infinity).frame(height: 80)
        .floatingCard()
    }
}
