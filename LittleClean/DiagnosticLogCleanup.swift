import Foundation

nonisolated enum DiagnosticLogCleanup {
    static let directoryPath = "/private/var/db/diagnostics"

    static func perform(
        measure: () -> Int64,
        erase: () throws -> Void
    ) throws -> DiagnosticLogCleanupSummary {
        let beforeBytes = measure()
        try erase()
        return DiagnosticLogCleanupSummary(beforeBytes: beforeBytes, afterBytes: measure())
    }
}

nonisolated struct DiagnosticLogCleanupSummary: Equatable, Sendable {
    let beforeBytes: Int64
    let afterBytes: Int64

    var reducedBytes: Int64 {
        max(0, beforeBytes - afterBytes)
    }
}
