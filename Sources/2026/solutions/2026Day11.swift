
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day11: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day11 }
}

// MARK: solve
extension Advent2026Day11 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        let now = ContinuousClock.now
        // TODO: implement solution
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed
        )
    }
}

// MARK: Solution
extension Advent2026Day11 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration

        package func prettyDescription() -> String {
            return "(part1: X, part2: Y)"
        }
    }
}