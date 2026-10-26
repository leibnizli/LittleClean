import SwiftUI

// LocalizedStringKey is an immutable value but does not declare Sendable in SwiftUI.
// CategoryItem crosses queues only as a value snapshot.
nonisolated struct CategoryItem: Identifiable, @unchecked Sendable {
    let id = UUID()
    let name: String
    let pathDescription: String
    let iconName: String
    let iconColor: Color
    var sizeBytes: Int64
    var sizeString: String
    var rule: CleanRule
    var children: [CategoryItem]? = nil
    // Read-only informational node: no checkbox, never cleaned (Finder reveal via finderPath)
    var isSelected: Bool = true
    // Real filesystem location to reveal in Finder (display-only nodes use a label as pathDescription)
    var isDisplayOnly: Bool = false
    var finderPath: String? = nil
    // Multiple real filesystem locations for aggregate rows (e.g. all devices of a runtime)
    var finderPaths: [String]? = nil
    // Override label shown in the Path column (used to show ancestor context in search results)
    var displayPath: String? = nil
    // Short description shown in the "Note" column (what this dir/tool is)
    var description: LocalizedStringKey? = nil
    // Select this node as one operation even when it has informational children.
    var isAtomicSelection: Bool = false
    // A reviewable path that contributes to its atomic parent's uninstall plan.
    var isSelectionDetail: Bool = false
    // The application bundle itself cannot be excluded from an uninstall plan.
    var isRequiredSelectionDetail: Bool = false
    // Paths to measure later (e.g. simulator version groups listed before sizing).
    var pendingSizePaths: [String]? = nil

    // Paths to hand to Finder; aggregate display-only rows may map to several locations.
    var finderRevealPaths: [String] {
        if isDisplayOnly {
            let paths = finderPaths ?? finderPath.map { [$0] } ?? []
            return paths.filter { !$0.isEmpty }
        }
        return pathDescription.isEmpty ? [] : [pathDescription]
    }
}

nonisolated enum SelectionState {
    case checked, unchecked, mixed

    var symbolName: String {
        switch self {
        case .checked: return "checkmark.square.fill"
        case .unchecked: return "square"
        case .mixed: return "minus.square.fill"
        }
    }
}
