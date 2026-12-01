
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day01: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day1 }
}

// MARK: solve
extension Advent2026Day01 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        guard let string = String(data: data, encoding: .utf8) else { throw .malformedData }
        let now = ContinuousClock.now
        var occurrences = [Substring:Int]()
        for number in string.split(separator: "\n") {
            occurrences[number, default: 0] += 1
        }
        var sorted = occurrences.sorted(by: { $0.value <= $1.value })
        let mostCommon1 = Int(sorted.removeLast().key)!
        let mostCommon2 = Int(sorted.removeLast().key)!
        let mostCommon3 = Int(sorted.removeLast().key)!
        let leastCommon1 = Int(sorted.removeFirst().key)!
        let leastCommon2 = Int(sorted.removeFirst().key)!
        let leastCommon3 = Int(sorted.removeFirst().key)!
        return .init(
            elapsed: ContinuousClock.now - now,
            mostCommon3IdsMultipliedTogether: mostCommon1 * mostCommon2 * mostCommon3,
            leastCommon3IdsMultipliedTogether: leastCommon1 * leastCommon2 * leastCommon3
        )
    }
}

// MARK: Solution
extension Advent2026Day01 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let mostCommon3IdsMultipliedTogether:Int
        package let leastCommon3IdsMultipliedTogether:Int

        package func prettyDescription() -> String {
            return "part1: \(mostCommon3IdsMultipliedTogether); part2: \(leastCommon3IdsMultipliedTogether)"
        }
    }
}