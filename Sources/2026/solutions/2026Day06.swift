
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day06: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day6 }
}

// MARK: solve
extension Advent2026Day06 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        guard let string = String(data: data, encoding: .utf8) else { throw .malformedData }
        let now = ContinuousClock.now
        var lights = [Int:Light]()
        for line in string.split(separator: "\n") {
            let light = Light(line: line)
            if lights[light.id] == nil {
                lights[light.id] = light
            } else {
                lights[light.id]!.connectedLightIDs.formUnion(light.connectedLightIDs)
            }
            for connectionID in light.connectedLightIDs {
                lights[
                    connectionID,
                    default: .init(id: connectionID, connectedLightIDs: [])
                ].connectedLightIDs.insert(light.id)
            }
        }
        let part1 = solvePart1(lights: lights)
        let part2 = solvePart2(lights: lights)
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            part1: part1,
            part2: part2
        )
    }

    package static func solvePart1(lights: [Int:Light]) -> Int {
        var cornerIDs = Set<Int>()
        // grid border first
        for con in lights {
            if con.value.connectedLightIDs.count == 2 {
                cornerIDs.insert(con.key)
            }
            print(con)
        }
        // 616 is too high
        return 0
    }

    package static func solvePart2(lights: [Int:Light]) -> Int {
        return 0
    }
}

// MARK: Light
extension Advent2026Day06 {
    package struct Light: Sendable {
        package let id:Int
        package fileprivate(set) var connectedLightIDs:Set<Int>

        init(
            id: Int,
            connectedLightIDs: Set<Int>
        ) {
            self.id = id
            self.connectedLightIDs = connectedLightIDs
        }

        package init(line: some StringProtocol) {
            var values = line.split(separator: "-")
            connectedLightIDs = Set<Int>(minimumCapacity: values.count-1)
            if values.count == 2 {
                for connection in values.removeLast().split(separator: ",") {
                    if let connectedLightID = Int(connection) {
                        connectedLightIDs.insert(connectedLightID)
                    }
                }
            }
            id = Int(values.removeLast())!
        }
    }
}

// MARK: Solution
extension Advent2026Day06 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:Int
        package let part2:Int

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: \(part2))"
        }
    }
}