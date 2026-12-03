
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day03: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day3 }
}

// MARK: solve
extension Advent2026Day03 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        guard let string = String(data: data, encoding: .utf8) else { throw .malformedData }
        return solve(map: string)
    }
    package static func solve(
        map: String
    ) -> Solution {
        let now = ContinuousClock.now
        let aligned = squaresInMap(map: map, countRotated: false)
        let rotated = squaresInMap(map: map, countRotated: true)
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            gridAlignedSquaresInMap: aligned,
            gridUnalignedSquaresInMap: rotated
        )
    }

    package static func squaresInMap(
        map: String,
        countRotated: Bool
    ) -> Int {
        let trees = map.treesInMap()
        var found = Set<Set<Vector>>()
        for tree1 in trees {
            for tree2 in trees {
                guard tree1 != tree2 else { continue }
                let offset = tree2 - tree1
                guard countRotated || offset.y == 0 else { continue }
                let tree3 = tree1 + .init(x: -offset.y, y: offset.x)
                let tree4 = tree3 + offset
                guard trees.contains(tree3), trees.contains(tree4) else { continue }
                found.insert([tree1, tree2, tree3, tree4])
            }
        }
        return found.count
    }
}

// MARK: string extensions
extension String {
    func treesInMap() -> Set<Vector> {
        var trees = Set<Vector>()
        var x = -1
        var y = 0
        for char in self {
            x += 1
            if char == "#" {
                trees.insert(.init(x: x, y: y))
            } else if char == "\n" {
                x = -1
                y += 1
            }
        }
        return trees
    }
}

// MARK: Solution
extension Advent2026Day03 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let gridAlignedSquaresInMap:Int
        package let gridUnalignedSquaresInMap:Int

        package func prettyDescription() -> String {
            return "(part1: \(gridAlignedSquaresInMap), part2: \(gridUnalignedSquaresInMap))"
        }
    }
}