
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
            let location = Location(
                line: line,
                locations: &locations
            )
            locations[location.name] = location
        }
        let part1 = Vector(x: 0, y: 0)// solvePart1(locations: &locations)
        let part2 = solvePart2(locations: &locations)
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

    package static func solvePart2(locations: inout [String:Location]) -> Vector {
        //locations["X"]!.computePosition(locations: &locations)
        if let pos = locations["X"]!.position {
            return pos
        }
        var missing = 0
        for location in locations.values {
            if location.position == nil {
                missing += 1
                print("\(location)")
            }
        }
        print("missing \(missing) locations")
        return .init(x: 0, y: 0)
    }
}

// MARK: Location
extension Advent2026Day07 {
    package final class Location: @unchecked Sendable, CustomStringConvertible {
        let name:String
        private(set) var position:Vector?
        var relativePositions:Set<RelativePosition>

        package init(
            line: some StringProtocol,
            locations: inout [String:Location]
        ) {
            let values = line.split(separator: " ")
            name = String(values[0])
            switch values.count {
            case 4: // at
                let pos = values[3].split(separator: ",")
                let x = Int(pos[0])!
                let y = Int(pos[1])!
                relativePositions = [.at(x: x, y: y)]
                position = .init(x: x, y: y)
            case 5: // from
                let pos = values[2].split(separator: ",")
                position = nil
                let parent = String(values[4])
                let x = Int(pos[0])!
                let y = Int(pos[1])!
                relativePositions = [.distanceFrom(
                    locationName: parent,
                    x: x,
                    y: y
                )]
                if locations[parent] == nil {
                    locations[parent] = .init(
                        name: parent,
                        relativePositions: []
                    )
                }
                locations[parent]!.relativePositions.insert(.distanceFrom(locationName: name, x: -x, y: -y))
            case 6: // between
                position = nil
                let parent1 = String(values[3])
                let parent2 = String(values[5])
                relativePositions = [.between(
                    location1Name: parent1,
                    location2Name: parent2
                )]
                if locations[parent1] == nil {
                    locations[parent1] = .init(
                        name: parent1,
                        relativePositions: []
                    )
                }
                locations[parent1]!.relativePositions.insert(.family(spouse: parent2, child: name))
                if locations[parent2] == nil {
                    locations[parent2] = .init(
                        name: parent2,
                        relativePositions: []
                    )
                }
                locations[parent2]!.relativePositions.insert(.family(spouse: parent1, child: name))
            default:
                fatalError("unsupported: \(line)")
            }
        }

        init(
            name: String,
            relativePositions: Set<RelativePosition>
        ) {
            self.name = name
            self.relativePositions = relativePositions
        }

        package var description: String {
            "Location(name: \(name), position: \(position), relativePositions: \(relativePositions))"
        }

        // MARK: compute position

        func computePosition(
            locations: inout [String:Location]
        ) {
            for relativePosition in relativePositions {
                computePosition(relativePosition: relativePosition, locations: &locations)
            }
        }

        private func computePosition(
            relativePosition: RelativePosition,
            locations: inout [String:Location]
        ) {
            guard position == nil else { return }
            switch relativePosition {
            case .at:
                break
            case .between(let location1Name, let location2Name):
                locations[location1Name]!.computePosition(
                    locations: &locations
                )
                locations[location2Name]!.computePosition(
                    locations: &locations
                )
                if let pos1 = locations[location1Name]!.position, let pos2 = locations[location2Name]!.position {
                    var pos = pos1 + pos2
                    pos.x /= 2
                    pos.y /= 2
                    position = pos
                }
            case .distanceFrom(let locationName, let x, let y):
                locations[locationName]!.computePosition(
                    locations: &locations
                )
                if let pos = locations[locationName]!.position {
                    position = .init(x: pos.x + x, y: pos.y + y)
                }
            case .family:
                break
            case .unknown:
                break
            }
        }

        func oldestSharedAncestry(
            locations: [String:Location]
        ) -> Location? {
            for relativePos in relativePositions {
                switch relativePos {
                case .family(let spouse, _):
                    return locations[spouse]!.oldestSharedAncestry(locations: locations)
                default:
                    break
                }
            }
            return nil
        }
    }
}

// MARK: relative position
extension Advent2026Day07 {
    enum RelativePosition: Sendable, Hashable {
        case at(x: Int, y: Int)
        case distanceFrom(locationName: String, x: Int, y: Int)
        case between(location1Name: String, location2Name: String)
        case family(spouse: String, child: String)
        case unknown
    }
}

// MARK: Solution
extension Advent2026Day07 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:Vector
        package let part2:Vector

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: \(part2))"
        }
    }
}