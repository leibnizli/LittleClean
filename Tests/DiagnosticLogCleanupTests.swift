import Foundation

@main
struct DiagnosticLogCleanupTests {
    static func main() throws {
        try successfulCommand()
        try commandFailure()
        try terminatedCommand()
        try launchFailure()
        try largeCommandOutput()
        protectedDirectoriesRemainBlocked()
        measuredReduction()
        try measureAroundCleanup()
        try canceledOrFailedCleanup()
        print("Diagnostic log cleanup tests passed (9 checks). No system logs were erased.")
    }

    private static func process(_ script: String) -> Process {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/bin/sh")
        process.arguments = ["-c", script]
        return process
    }

    private static func successfulCommand() throws {
        try DiagnosticLogCommand.runAndCheckExit(process("printf 'done'; printf 'warning' >&2"))
    }

    private static func commandFailure() throws {
        do {
            try DiagnosticLogCommand.runAndCheckExit(process("printf 'permission denied' >&2; exit 17"))
            fatalError("A failed command must not report success.")
        } catch let error as NSError {
            precondition(error.code == 17)
            precondition(error.localizedDescription == "permission denied")
        }
    }

    private static func terminatedCommand() throws {
        do {
            try DiagnosticLogCommand.runAndCheckExit(process("kill -TERM $$"))
            fatalError("A terminated command must not report success.")
        } catch let error as NSError {
            precondition(error.code == 15)
            precondition(!error.localizedDescription.isEmpty)
        }
    }

    private static func launchFailure() throws {
        let command = Process()
        command.executableURL = URL(fileURLWithPath: "/nonexistent/LittleClean-test-command")
        do {
            try DiagnosticLogCommand.runAndCheckExit(command)
            fatalError("A command that never launched must not report success.")
        } catch {
            precondition((error as NSError).code != 0)
        }
    }

    private static func largeCommandOutput() throws {
        // More than a pipe buffer: waiting before draining would deadlock.
        try DiagnosticLogCommand.runAndCheckExit(process("/usr/bin/head -c 262144 /dev/zero"))
    }

    private static func protectedDirectoriesRemainBlocked() {
        for path in ["/private/var/db", DiagnosticLogCleanup.directoryPath, "/private/var/db/diagnostics/Special"] {
            precondition(!HelperPathPolicy.allowsRemoval(of: path))
        }
    }

    private static func measuredReduction() {
        precondition(DiagnosticLogCleanup.directoryPath == "/private/var/db/diagnostics")
        let summary = DiagnosticLogCleanupSummary(beforeBytes: 2_453_944 * 1024, afterBytes: 604_016 * 1024)
        precondition(summary.reducedBytes == 1_894_326_272)
        precondition(DiagnosticLogCleanupSummary(beforeBytes: 100, afterBytes: 150).reducedBytes == 0)
    }

    private static func measureAroundCleanup() throws {
        var bytes: Int64 = 500
        var events: [String] = []
        let summary = try DiagnosticLogCleanup.perform(
            measure: {
                events.append("measure")
                return bytes
            },
            erase: {
                events.append("erase")
                bytes = 100
            }
        )
        precondition(events == ["measure", "erase", "measure"])
        precondition(summary == DiagnosticLogCleanupSummary(beforeBytes: 500, afterBytes: 100))
    }

    private static func canceledOrFailedCleanup() throws {
        for failure in [CocoaError(.userCancelled) as Error, CocoaError(.fileWriteNoPermission)] {
            var measurements = 0
            var summary: DiagnosticLogCleanupSummary?
            do {
                summary = try DiagnosticLogCleanup.perform(
                    measure: {
                        measurements += 1
                        return 500
                    },
                    erase: { throw failure }
                )
                fatalError("A canceled or failed cleanup must not produce a success summary.")
            } catch {
                precondition(summary == nil)
                precondition(measurements == 1)
                precondition((error as NSError).code == (failure as NSError).code)
            }
        }
    }
}
