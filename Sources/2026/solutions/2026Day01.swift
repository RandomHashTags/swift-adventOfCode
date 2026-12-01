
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
        var occurrences = [Int:Int]()
        var startIndex = string.startIndex
        while startIndex < string.endIndex {
            let number = string[startIndex..<string.index(startIndex, offsetBy: 3)]
            occurrences[Int(number)!, default: 0] += 1
            startIndex = string.index(startIndex, offsetBy: 4, limitedBy: string.endIndex) ?? string.endIndex
        }
        var sorted = occurrences.sorted(by: { $0.value <= $1.value })
        let mostCommon3IdsMultipliedTogether = sorted.removeLast().key * sorted.removeLast().key * sorted.removeLast().key
        let leastCommon3IdsMultipliedTogether = sorted[0].key * sorted[1].key * sorted[2].key
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            mostCommon3IdsMultipliedTogether: mostCommon3IdsMultipliedTogether,
            leastCommon3IdsMultipliedTogether: leastCommon3IdsMultipliedTogether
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
            return "(part1: \(mostCommon3IdsMultipliedTogether), part2: \(leastCommon3IdsMultipliedTogether))"
        }
    }
}