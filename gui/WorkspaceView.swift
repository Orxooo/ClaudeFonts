// Copyright (C) 2026 Orxooo
// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI
import AppKit

// The workspace owns presentation only. Model remains the sole owner of CLI work.
enum WorkspaceTab: String, CaseIterable, Identifiable {
    case overview, fonts, code, background, themes, mods, logs
    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .overview: "square.grid.2x2"
        case .fonts: "textformat"
        case .code: "curlybraces"
        case .background: "circle.lefthalf.filled"
        case .themes: "square.stack.3d.up"
        case .mods: "puzzlepiece.extension"
        case .logs: "list.bullet.rectangle"
        }
    }
    func title(_ lang: Lang) -> String {
        switch (self, lang) {
        case (.overview, .zh): "概览"
        case (.fonts, .zh): "字体"
        case (.code, .zh): "代码"
        case (.background, .zh): "背景"
        case (.themes, .zh): "主题"
        case (.mods, .zh): "Mods"
        case (.logs, .zh): "日志"
        case (.overview, _): "Overview"
        case (.fonts, _): "Fonts"
        case (.code, _): "Code"
        case (.background, _): "Background"
        case (.themes, _): "Themes"
        case (.mods, _): "Mods"
        case (.logs, _): "Logs"
        }
    }
}

enum WorkspaceCommand: Hashable { case doctor, open, restore, help, about }

struct WorkspaceView: View {
    @StateObject var model = Model()
    @StateObject var mods = ModsStore()
    @StateObject var updates = UpdateWatcher()
    @StateObject var backgroundPicker = WorkspaceBackgroundPicker()
    @ObservedObject var copy = Copy.shared
    @State var tab: WorkspaceTab = .overview
    @State var showHelp = false
    struct Prompt: Identifiable {
        let id = UUID()
        let title: String
        let message: String
        var confirm = t("sheet.ok")
        var destructive = false
        var action: (() -> Void)?
    }
    @State var prompt: Prompt?
    @State private var modDetail: ModListing?
    @State var showApplying = false
    @State var showDetails = false
    @State var themeDraft: WorkspaceThemeDraft?
    @State var previewDark = false
    @State var includeStyleChanges = false
    @State var applyingSelection = false
    @State var permissionGranted: Bool?
    @State var selectedCodeRegion: CodeRegion = .reply
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.openWindow) var openWindow
    @Environment(\.accessibilityReduceMotion) var reduceMotion
    @Namespace var navigationSelection
    @Namespace var previewSelection

    var ink: Color { WorkspaceDesign.ink(colorScheme) }
    let accent = WorkspaceDesign.accent
    var quiet: Color { WorkspaceDesign.canvas(colorScheme) }
    var surface: Color { WorkspaceDesign.surface(colorScheme) }
    var motion: Animation? { reduceMotion ? nil : .smooth(duration: 0.26) }
    var lang: Lang { copy.effective }

    @State private var compact = false
    @State private var hoveredTab: WorkspaceTab?

    private enum Layout {
        static let gap: CGFloat = 16
        static let sidebarInset: CGFloat = 10
        static let barHeight: CGFloat = 70
    }

    private var sidebarToggle: some View {
        Button {
            withAnimation(motion) { compact.toggle() }
        } label: {
            Image(systemName: "sidebar.left").foregroundStyle(accent).frame(width: 30, height: 30)
        }
        .buttonStyle(.plain)
        .help(l("切换侧边栏", "Toggle sidebar"))
        .keyboardShortcut("s", modifiers: [.command, .control])
    }

    private var sidebar: some View {
        VStack(spacing: 5) {
            HStack(spacing: 0) {
                WorkspaceWindowControls().fixedSize()
                if !compact {
                    Spacer()
                    sidebarToggle
                }
            }
            .padding(.horizontal, compact ? 0 : 10)
            .frame(height: 42)
            HStack(spacing: 4) {
                Image(nsImage: NSApplication.shared.applicationIconImage)
                    .resizable().frame(width: 36, height: 36)
                if !compact {
                    Text("ClaudeFonts").font(.system(size: 17, weight: .semibold, design: .rounded))
                        .fixedSize()
                }
            }
            .padding(.leading, compact ? 0 : 6)
            .frame(maxWidth: .infinity, alignment: compact ? .center : .leading)
            .frame(height: 48)
            .padding(.bottom, 6)
            ForEach(WorkspaceTab.allCases) { item in
                if item == .mods { Divider().padding(9) }
                Button { tab = item } label: {
                    HStack(spacing: 12) {
                        Image(systemName: item.symbol).frame(width: 20)
                        if !compact { Text(item.title(lang)).lineLimit(1) }
                    }
                    .font(.system(size: 14, weight: tab == item ? .semibold : .medium))
                    .foregroundStyle(tab == item ? .white : ink.opacity(0.8))
                    .padding(.horizontal, compact ? 0 : 14)
                    .frame(maxWidth: .infinity, alignment: compact ? .center : .leading)
                    .frame(height: 42)
                    .background {
                        if tab == item {
                            RoundedRectangle(cornerRadius: 14).fill(accent.gradient)
                                .matchedGeometryEffect(id: "selected-tab", in: navigationSelection)
                        } else if hoveredTab == item {
                            RoundedRectangle(cornerRadius: 14).fill(ink.opacity(0.06))
                        }
                    }
                    .contentShape(RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
                .onHover { hovering in hoveredTab = hovering ? item : nil }
                .help(item.title(lang))
                .accessibilityLabel(item.title(lang))
                .accessibilityAddTraits(tab == item ? .isSelected : [])
            }
            Spacer(minLength: 0)
            Button { openWindow(id: "about") } label: {
                Label("v" + Updater.version, systemImage: "info.circle")
                    .font(.caption).foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
            .frame(height: Layout.barHeight)
        }
        .padding(.horizontal, Layout.sidebarInset)
        .frame(width: compact ? 82 : 196)
        .floatingBar()
        .animation(motion, value: tab)
    }

    private var actions: some View {
        HStack(spacing: 12) {
            WorkspaceDropdown<WorkspaceCommand?>(title: l("更多操作", "More actions"),
                selection: Binding(get: { nil }, set: { command in
                    switch command {
                    case .doctor: model.doctor(); tab = .logs
                    case .open: model.openTarget()
                    case .restore:
                        prompt = Prompt(title: t("sheet.restore.title"),
                                        message: t("sheet.restore.body", ["{target}": model.target.label]),
                                        confirm: t("action.restore"), destructive: true) {
                            model.uninstall()
                            tab = .logs
                        }
                    case .help: showHelp = true
                    case .about: openWindow(id: "about")
                    case nil: break
                    }
                }), options: [
                    WorkspaceOption(value: .doctor, title: t("action.doctor")),
                    WorkspaceOption(value: .open, title: t("action.open")),
                    WorkspaceOption(value: .restore, title: t("action.restore"),
                        enabled: !model.busy && model.exists(model.target), destructive: true),
                    WorkspaceOption(value: .help, title: t("help.title")),
                    WorkspaceOption(value: .about, title: t("about.title"))
                ], symbol: "ellipsis").frame(width: 62).id("workspace-actions").accessibilityLabel(l("更多操作", "More actions"))

            WorkspaceDropdown(title: l("界面语言", "Interface language"), selection: $copy.lang,
                options: Lang.allCases.map { WorkspaceOption(value: $0, title: languageTitle($0)) },
                symbol: "character.bubble").frame(width: 62).id("workspace-language").accessibilityLabel(l("界面语言", "Interface language"))
        }
        .frame(width: 136, height: 38)
        .accessibilityElement(children: .contain)
    }

    private var detail: some View {
        GeometryReader { geometry in
            let width = geometry.size.width - 2 * Layout.gap
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    switch tab {
                    case .overview: overview
                    case .fonts: fonts
                    case .code: code
                    case .background: background
                    case .themes: themes
                    case .mods: modsView
                    case .logs: logs
                    }
                }
                .buttonStyle(WorkspaceActionStyle())
                .frame(width: width, alignment: .leading)
                .padding(.vertical, Layout.gap)
                .frame(maxWidth: .infinity)
            }
            .id(tab)
            .contentShape(Rectangle())
            .mask {
                VStack(spacing: 0) {
                    LinearGradient(colors: [.clear, .black], startPoint: .top, endPoint: .bottom).frame(height: 16)
                    Color.black
                    LinearGradient(colors: [.black, .clear], startPoint: .top, endPoint: .bottom).frame(height: 16)
                }
            }
            .padding(.vertical, Layout.barHeight)
            .overlay(alignment: .top) {
                heading.frame(width: width).floatingBar()
            }
            .overlay(alignment: .bottom) {
                applyBar.frame(width: width, height: Layout.barHeight).floatingBar()
            }
        }
    }

    private var modsView: ModsView {
        ModsView(store: mods, zh: lang == .zh, locked: model.busy || applyingSelection, detail: $modDetail)
    }

    private var presentingDialog: Bool {
        showApplying || prompt != nil || themeDraft != nil || showHelp || modDetail != nil
    }

    var body: some View {
        HStack(spacing: 0) {
            sidebar.padding(.leading, Layout.gap)
            detail
        }
        .padding(.vertical, Layout.gap)
        .background {
            ZStack {
                quiet
                RadialGradient(colors: [accent.opacity(0.055), .clear],
                               center: .bottomLeading, startRadius: 0, endRadius: 700)
                RadialGradient(colors: [accent.opacity(0.09), .clear],
                               center: .topTrailing, startRadius: 0, endRadius: 680)
            }
        }
        .disabled(presentingDialog || applyingSelection || mods.busy)
        .allowsHitTesting(!presentingDialog)
        // A system sheet dims the entire rectangular frame, including the transparent corners.
        .overlay {
            if presentingDialog {
                Color.black.opacity(0.24)
                dialog
                    .background(surface)
                    .clipShape(RoundedRectangle(cornerRadius: WorkspaceDesign.barRadius))
                    .shadow(color: .black.opacity(0.19), radius: 26, y: 12)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: WorkspaceDesign.barRadius + Layout.gap, style: .circular))
        .containerBackground(.clear, for: .window)
        .ignoresSafeArea(.container, edges: .top)
        .frame(minWidth: 1040, minHeight: 640)
        .tint(accent)
        .focusEffectDisabled()
        .scrollIndicators(.never)
        .onAppear {
            model.loadFonts()
            model.loadConfig()
            model.loadThemes()
            model.refreshAll()
            updates.checkIfDue()
        }
        .onChange(of: model.appMgmtDenied) { _, denied in
            if denied { tab = .overview }
        }
        .onChange(of: model.target) { _, _ in
            permissionGranted = nil
            model.appMgmtDenied = false
        }
    }

    @ViewBuilder private var dialog: some View {
        if showApplying {
            applyingSheet
        } else if let item = prompt {
            VStack(alignment: .leading, spacing: 16) {
                Text(item.title).font(.title2.bold())
                Text(item.message).fixedSize(horizontal: false, vertical: true)
                HStack {
                    Spacer()
                    if item.action != nil {
                        Button(t("sheet.cancel")) { prompt = nil }
                            .buttonStyle(WorkspaceActionStyle()).keyboardShortcut(.cancelAction)
                    }
                    Button(item.confirm) {
                        prompt = nil
                        item.action?()
                    }
                    .buttonStyle(WorkspaceActionStyle(prominent: true, destructive: item.destructive))
                }
            }
            .padding(26).frame(width: 440)
            .onExitCommand { prompt = nil }
        } else if let draft = themeDraft {
            WorkspaceThemeNameSheet(model: model, draft: draft) { themeDraft = nil }
                .id(draft.id)
        } else if showHelp {
            helpSheet
        } else if let entry = modDetail {
            modsView.detailView(entry).buttonStyle(WorkspaceActionStyle())
        }
    }

    var heading: some View {
        HStack(spacing: 12) {
            if compact { sidebarToggle }
            VStack(alignment: .leading, spacing: 3) {
                Text(tab.title(lang))
                    .font(.system(size: 21, weight: .semibold))
                    .foregroundStyle(ink)
                Text(subtitle)
                    .font(.system(size: 12)).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .gesture(WindowDragGesture())
            if tab != .overview && tab != .mods {
                WorkspaceDropdown(title: l("目标", "Target"), selection: Binding(
                    get: { model.target },
                    set: { model.target = $0; model.refresh($0) }
                ), options: availableTargets.map { WorkspaceOption(value: $0, title: $0.label) })
                .frame(width: 180)
            }
            actions
        }
        .padding(.horizontal, 22)
        .frame(height: Layout.barHeight)
    }

    var subtitle: String {
        switch tab {
        case .overview: l("选择要调整的 Claude 应用，查看当前状态。", "Choose a Claude app and check its status.")
        case .fonts: l("预览中英文字体，调整字号、行距和阅读宽度。", "Preview fonts and adjust size, spacing and reading width.")
        case .code: l("分别设置代码块、差异视图、编辑器和终端的字体。", "Set fonts for code blocks, diffs, the editor and the terminal.")
        case .background: l("选择浅色背景，调整深色模式配色。", "Choose a light background and a dark color scheme.")
        case .themes: l("保存喜欢的组合，在不同工作场景间切换。", "Save your favorite styles and switch between workflows.")
        case .mods: l("浏览社区扩展，通过 Claude Code 安装、检查更新和管理插件。", "Browse extensions and manage plugins with Claude Code.")
        case .logs: l("查看当前状态与本次运行记录。", "Review status and the current session.")
        }
    }

    var availableTargets: [Target] {
        model.customAppPath.isEmpty ? [.production, .testCopy] : [.production, .testCopy, .custom]
    }

    func languageTitle(_ choice: Lang) -> String {
        switch choice {
        case .auto: t("about.lang.auto")
        case .zh: "简体中文"
        case .en: "English"
        }
    }

    var applyBar: some View {
        Group {
            if tab == .mods { modsApplyBar }
            else { styleApplyBar }
        }
    }

    var styleApplyBar: some View {
        HStack(spacing: 16) {
            Image(systemName: model.hasUnapplied ? "circle.dotted" :
                    model.current.patched ? "checkmark" : "square.dashed")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(accent)
                .frame(width: 42, height: 42)
                .background(accent.opacity(0.10), in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 3) {
                Text(model.hasUnapplied ? l("有设置尚未应用", "Changes are ready to apply") :
                        l("当前目标", "Current target"))
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(model.hasUnapplied ? accent : .secondary)
                Text(model.target.label)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(ink)
            }
            Spacer()
            Button { beginApply() } label: {
                Label(l("应用设置", "Apply changes"), systemImage: "arrow.down.to.line.compact")
                    .frame(minWidth: 130)
            }
            .buttonStyle(WorkspaceActionStyle(prominent: true))
            .help(t(model.current.patched ? "action.reapply" : "action.apply",
                    ["{target}": model.target.label]))
            .disabled(model.busy || mods.busy || applyingSelection || !styleEligible)
        }
        .padding(.horizontal, 22)
        .animation(motion, value: model.hasUnapplied)
    }

    var modsApplyBar: some View {
        HStack(spacing:14) {
            VStack(alignment:.leading, spacing:5) {
                Text(l("\(mods.queue.count) 项 Mods 更改", "\(mods.queue.count) Mods changes"))
                    .font(.system(size:14, weight:.semibold))
                Toggle(l("同时应用样式到 \(model.target.label)", "Also apply styles to \(model.target.label)"), isOn:$includeStyleChanges)
                    .toggleStyle(.checkbox).font(.system(size:11)).disabled(model.busy || mods.busy || applyingSelection)
            }
            Spacer()
            if applyingSelection || mods.busy { ProgressView().controlSize(.small) }
            Button { beginApply() } label: {
                Label(l("应用所选更改", "Apply selected changes"), systemImage:"arrow.down.to.line.compact")
            }.buttonStyle(WorkspaceActionStyle(prominent:true))
                .disabled(model.busy || mods.busy || applyingSelection ||
                    (mods.queue.isEmpty && !includeStyleChanges) ||
                    (!mods.queue.isEmpty && !mods.canMutate) ||
                    (includeStyleChanges && !styleEligible))
        }
        .padding(.horizontal, 22)
    }

    // MARK: Actions and sheets

    func chooseCustomApp() {
        let picker = NSOpenPanel()
        picker.canChooseDirectories = false
        picker.canChooseFiles = true
        picker.allowedContentTypes = [.applicationBundle]
        picker.directoryURL = URL(fileURLWithPath: "/Applications")
        picker.message = t("target.choose.msg")
        guard picker.runModal() == .OK, let url = picker.url else { return }
        model.customAppPath = url.path
        model.target = .custom
        model.refresh(.custom)
    }

    func showQuitPrompt() {
        prompt = Prompt(title: l("请先退出 Claude", "Quit Claude first"),
                        message: l("从 Claude 菜单选择“退出 Claude”，再点击“应用设置”。只关闭窗口不会退出应用。", "Choose Quit Claude from the Claude menu, then apply settings again. Closing the window does not quit the app."))
    }

    func beginApply() {
        if (tab != .mods || includeStyleChanges) && model.targetRunning { showQuitPrompt(); return }
        if (tab != .mods || includeStyleChanges) && model.target == .production {
            let selectedMods = tab == .mods && !mods.queue.isEmpty
            let first = selectedMods ? l("先应用所选 Mods。即使样式应用失败，已完成的插件操作也会保留。", "Selected Mods run first. Completed plugin changes remain in place if styling fails. ") : ""
            let warning = l("ClaudeFonts 将备份 Claude，写入样式并重新签名。重新签名可能影响自动更新，请在更新 Claude 前还原应用。",
                            "ClaudeFonts will back up Claude, apply your styles and re-sign the app. This can prevent automatic updates. Restore Claude before updating it.")
            prompt = Prompt(title: l("应用到正式 Claude？", "Apply to the main Claude app?"),
                            message: first + warning, confirm: t("sheet.apply.go"), action: runSelectedChanges)
        }
        else { runSelectedChanges() }
    }

    var styleEligible: Bool {
        model.exists(model.target) && model.appearanceValid && (model.current.canApply || model.hasUnsavedChanges)
    }

    func runSelectedChanges() {
        guard !applyingSelection && !model.busy && !mods.busy else { return }
        let applyStyles = tab != .mods || includeStyleChanges
        let selectedTarget = model.target
        let selectedStyle = model.settingsSnapshot
        // Other pages apply styles only; the Mods queue remains explicitly selected on its own page.
        let applyMods = tab == .mods && !mods.queue.isEmpty
        applyingSelection = true
        Task {
            if applyMods {
                let ok = await mods.apply()
                if !ok { applyingSelection = false; return }
                if applyStyles {
                    model.log = String((model.log + "\nMods\n" + mods.log + "\n/reload-plugins\n").suffix(250_000))
                }
            }
            if applyStyles {
                guard model.target == selectedTarget && model.settingsSnapshot == selectedStyle && styleEligible else {
                    mods.error = l("样式、目标或可应用状态在执行期间改变，请确认后重新应用。", "The style, target or apply eligibility changed during the operation. Review it and apply again.")
                    applyingSelection = false; tab = .mods; return
                }
                runApply()
            }
            applyingSelection = false
        }
    }

    func chooseClassicPreset() {
        model.scope = "cjk"
        model.fontFamily = ClassicPreset.font
        model.fontScale = ClassicPreset.scale
        model.bgColor = ClassicPreset.bg
        model.fontMono = ""
        model.fontMonoScale = 100
        model.codeSettings = Dictionary(uniqueKeysWithValues:
            CodeRegion.allCases.map { ($0, CodeRegionSetting()) })
        model.fontScaleUI = 100
        model.latinScope = "all"
        model.mode = "auto"
        model.appearance = StyleSchema.extraDefaults
    }

    func runApply() {
        guard !model.targetRunning else { showQuitPrompt(); return }
        showApplying = true
        model.install { ok in
            showApplying = false
            tab = .logs
            if ok {
                model.openTarget()
                prompt = Prompt(title: t("sheet.restart.title"), message: t("sheet.restart.body"))
            }
        }
    }

    var applyingSheet: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(spacing: 10) {
                ProgressView()
                Text(t("sheet.applying.title")).font(.system(size: 18, weight: .semibold))
            }
            Text(model.target.label).font(.system(size: 12)).foregroundStyle(.secondary)
            ScrollView {
                Text(model.log.isEmpty ? "…" : model.log)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(15)
            }
            .font(.system(size: 11, design: .monospaced))
            .frame(height: 180)
            .background(Color(hex: 0x1C2229).opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
            Text(t("sheet.applying.keychain"))
                .font(.system(size: 11.5)).foregroundStyle(.secondary)
        }
        .padding(25).frame(width: 520)
    }

    var helpSheet: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text(t("help.title"))
                        .font(.system(size: 24, weight: .semibold))
                    Text(l("按顺序完成设置，应用后在 Claude 中查看效果。",
                           "Set up your preferences, then check the result in Claude."))
                        .font(.system(size: 12)).foregroundStyle(.secondary)
                }
                Spacer()
                Button { showHelp = false } label: { Image(systemName: "xmark") }.buttonStyle(.plain).focusEffectDisabled()
            }
            .padding(.horizontal, 27).padding(.top, 25).padding(.bottom, 20)
            Divider()
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    ForEach(helpSteps.indices, id: \.self) { step in
                        HStack(alignment: .top, spacing: 15) {
                            Text(String(format: "%02d", step + 1))
                                .font(.system(size: 13, weight: .bold, design: .monospaced))
                                .foregroundStyle(accent)
                                .frame(width: 28, alignment: .leading)
                            VStack(alignment: .leading, spacing: 7) {
                                Text(helpSteps[step].0)
                                    .font(.system(size: 14, weight: .semibold))
                                Text(helpSteps[step].1)
                                    .font(.system(size: 12.5))
                                    .foregroundStyle(.secondary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }
                .padding(27)
            }
            .frame(height: 350)
            Divider()
            HStack {
                Text(l("测试副本使用独立的新配置，不复制正式 Claude 的登录或会话。",
                       "A test copy uses a fresh profile without copying sign-in or sessions from the main Claude."))
                    .font(.system(size: 11)).foregroundStyle(.secondary)
                Spacer()
                Button(t("sheet.ok")) { showHelp = false }
                    .keyboardShortcut(.cancelAction)
                    .buttonStyle(WorkspaceActionStyle(prominent: true))
            }
            .padding(.horizontal, 27).padding(.vertical, 16)
        }
        .frame(width: 620)
    }

    var helpSteps: [(String, String)] {
        [
            (l("检测权限", "Check access"),
             l("在“概览”点击“检测权限”，首次检测可能弹出授权请求。授权由 macOS 保存。若访问被拒绝，按提示前往“App 管理”设置，再重新检测。",
               "Choose Check access in Overview. The first check may ask for approval, which macOS saves. If access is denied, open App Management settings and check again.")),
            (l("选择目标", "Choose a target"),
             l("先选正式 Claude，或创建测试 Claude 副本验证效果。测试副本使用独立应用和配置目录。",
               "Select the main Claude or create a test copy to check the result. The copy has a separate app and profile.")),
            (l("调整样式", "Tune the appearance"),
             l("在“字体”“代码”“背景”页面调整。预览仅供参考，修改需要点击底部“应用设置”才会写入所选应用。",
               "Use Fonts, Code, and Background. Previews are local; choose Apply changes at the bottom to update the selected app.")),
            (l("应用与还原", "Apply and restore"),
             l("首次应用前会备份 Claude。更新 Claude 前，请在“更多操作”中选择“还原应用”。更新后重新检查兼容性，再应用设置。",
               "ClaudeFonts backs up Claude before the first change. Before updating Claude, choose More actions → Restore app. After the update, check compatibility and reapply your settings."))
        ]
    }
}
