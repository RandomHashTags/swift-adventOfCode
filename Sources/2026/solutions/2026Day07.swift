
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day07: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day7 }
}

// MARK: solve
extension Advent2026Day07 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        guard let string = String(data: data, encoding: .utf8) else { throw .malformedData }
        let now = ContinuousClock.now
        var locations = [String:Location]()
        for line in string.split(separator: "\n") {
            let location = Location(line: line)
            locations[location.name] = location
        }
        let part1 = solvePart1(locations: &locations)
        let part2 = solvePart2()
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            part1: part1,
            part2: part2
        )
    }

    package static func solvePart1(locations: inout [String:Location]) -> Vector {
        locations["SHOVEL"]!.computePosition(locations: &locations)
        return locations["SHOVEL"]!.position!
    }

    package static func solvePart2() -> Int {
        return 0
    }
}

// MARK: Location
extension Advent2026Day07 {
    package final class Location: @unchecked Sendable {
        let name:String
        private(set) var position:Vector?
        let relativePosition:RelativePosition

        package init(line: some StringProtocol) {
            let values = line.split(separator: " ")
            name = String(values[0])
            switch values.count {
            case 4: // at
                let pos = values[3].split(separator: ",")
                let vector = Vector(x: Int(pos[0])!, y: Int(pos[1])!)
                relativePosition = .at(vector)
                position = vector
            case 5: // from
                let pos = values[2].split(separator: ",")
                position = nil
                relativePosition = .distanceFrom(
                    locationName: String(values[4]),
                    x: Int(pos[0])!,
                    y: Int(pos[1])!
                )
            case 6: // between
                position = nil
                relativePosition = .between(
                    location1Name: String(values[3]),
                    location2Name: String(values[5])
                )
            default:
                fatalError("unsupported: \(line)")
            }
        }

        func computePosition(locations: inout [String:Location]) {
            guard position == nil else { return }
            switch relativePosition {
            case .between(let location1Name, let location2Name):
                guard locations[location1Name] != nil else { fatalError("missing location: \(location1Name)") }
                locations[location1Name]!.computePosition(locations: &locations)
                guard locations[location2Name] != nil else { fatalError("missing location: \(location2Name)") }
                locations[location2Name]!.computePosition(locations: &locations)
                var pos = locations[location1Name]!.position! + locations[location2Name]!.position!
                pos.x /= 2
                pos.y /= 2
                position = pos
            case .distanceFrom(let locationName, let x, let y):
                guard locations[locationName] != nil else { fatalError("missing location: \(locationName)") }
                locations[locationName]!.computePosition(locations: &locations)
                let pos = locations[locationName]!.position!
                position = .init(x: pos.x + x, y: pos.y + y)
            default:
                fatalError("unsupported: \(self)")
            }
        }
    }
}

// MARK: relative position
extension Advent2026Day07 {
    enum RelativePosition: Sendable {
        case at(Vector)
        case distanceFrom(locationName: String, x: Int, y: Int)
        case between(location1Name: String, location2Name: String)
    }
}

// MARK: Solution
extension Advent2026Day07 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:Vector
        package let part2:Int

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: \(part2))"
        }
    }
}