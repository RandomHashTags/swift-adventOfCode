
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day02: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day2 }
}

// MARK: solve
extension Advent2026Day02 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        guard let string = String(data: data, encoding: .utf8) else { throw .malformedData }
        return solve(instructions: string)
    }
    package static func solve(instructions: String) -> Solution {
        let now = ContinuousClock.now
        var distanceTraveled = 0
        var waypoint = Waypoint.red
        var instructionOccurrences = [Waypoint:Int]()
        for instructionChar in instructions {
            let next = Waypoint(rawValue: instructionChar)!
            instructionOccurrences[next, default: 0] += 1
            distanceTraveled += waypoint.distanceTo(next: next)
            waypoint = next
        }
        var rearrangedLongestDistanceTraveled = 0
        var previous = Waypoint.red
        while !instructionOccurrences.isEmpty {
            if let v = instructionOccurrences[previous] {
                rearrangedLongestDistanceTraveled += (6 * (v - (previous == .red ? 0 : 1)))
                instructionOccurrences[previous] = nil
            }
            guard let next = instructionOccurrences.max(by: {
                $0.key.distanceTo(next: previous) >= $1.key.distanceTo(next: previous)
            })?.key else {
                break
            }
            rearrangedLongestDistanceTraveled += previous.distanceTo(next: next)
            previous = next
        }
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            distanceTraveled: distanceTraveled,
            rearrangedLongestDistanceTraveled: rearrangedLongestDistanceTraveled
        )
    }
}

// MARK: Waypoint
extension Advent2026Day02 {
    enum Waypoint: Character, Sendable {
        case red = "r"
        case orange = "o"
        case yellow = "y"
        case green = "g"
        case blue = "b"
        case violet = "v"

        var position: Int {
            switch self {
            case .red: 1
            case .orange: 2
            case .yellow: 3
            case .green: 4
            case .blue: 5
            case .violet: 6
            }
        }

        func distanceTo(
            next: Self
        ) -> Int {
            guard self != next else { return 6 }
            let pos = position
            let nextPos = next.position
            return nextPos > pos ? nextPos - pos : (6 - pos) + nextPos
        }
    }
}

// MARK: Solution
extension Advent2026Day02 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let distanceTraveled:Int
        package let rearrangedLongestDistanceTraveled:Int

        package func prettyDescription() -> String {
            return "(part1: \(distanceTraveled), part2: \(rearrangedLongestDistanceTraveled))"
        }
    }
}