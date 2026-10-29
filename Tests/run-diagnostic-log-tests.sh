#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
test_dir=$(mktemp -d "${TMPDIR:-/tmp}/LittleClean-diagnostic-tests.XXXXXX")
trap 'rm -rf "$test_dir"' EXIT HUP INT TERM

xcrun swiftc -module-cache-path "$test_dir/ModuleCache" \
    "$repo_dir/LittleClean/DiagnosticLogCleanup.swift" \
    "$repo_dir/LittleCleanHelper/LittleCleanHelperProtocol.swift" \
    "$repo_dir/LittleCleanHelper/HelperService.swift" \
    "$repo_dir/Tests/DiagnosticLogCleanupTests.swift" \
    -o "$test_dir/DiagnosticLogCleanupTests"
"$test_dir/DiagnosticLogCleanupTests"
