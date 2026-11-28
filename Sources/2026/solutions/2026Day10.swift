
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day10: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day10 }
}

// MARK: solve
extension Advent2026Day10 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        let now = ContinuousClock.now
        // TODO: implement solution
        return .init(
            elapsed: ContinuousClock.now - now
        )
    }
}

// MARK: Solution
extension Advent2026Day10 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration

        package func prettyDescription() -> String {
            return "// TODO: fixme"
        }
    }
}