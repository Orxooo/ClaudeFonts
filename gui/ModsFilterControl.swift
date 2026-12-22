// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI

struct ModsFilterControl: View {
    struct Option { let id: String; let title: String }
    let label: String
    let options: [Option]
    @Binding var selection: String

    var body: some View {
        WorkspaceDropdown(title: label, selection: $selection,
                          options: options.map { WorkspaceOption(value: $0.id, title: $0.title) })
            .accessibilityIdentifier("ClaudeFonts.Mods." + label)
    }
}
