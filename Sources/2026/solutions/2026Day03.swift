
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
    package static func solve(map: String) -> Solution {
        let now = ContinuousClock.now
        let elapsed = ContinuousClock.now - now
        let squaresInMap = squaresInMap(map: map)
        return .init(
            elapsed: elapsed,
            gridAlignedSquaresInMap: squaresInMap.aligned,
            gridUnalignedSquaresInMap: squaresInMap.unaligned
        )
    }
    
    package static func squaresInMap(map: String) -> (aligned: Int, unaligned: Int) {
        var lineCount = 0
        for char in map {
            if char == "\n" {
                break
            }
            lineCount += 1
        }
        return squares(
            lineCount: lineCount,
            trees: map.treesInMap()
        )
    }

    package static func squares(
        lineCount: Int,
        trees: Set<Tree>
    ) -> (aligned: Int, unaligned: Int) {
        var aligned = 0
        for tree in trees {
            for offset in 1..<lineCount {
                if     trees.contains(.init(x: tree.x,          y: tree.y + offset))
                    && trees.contains(.init(x: tree.x + offset, y: tree.y))
                    && trees.contains(.init(x: tree.x + offset, y: tree.y + offset))
                {
                    aligned += 1
                }
            }
        }

        var unaligned = 0
        return (aligned, unaligned)
    }
}

// MARK: string extensions
extension String {
    func treesInMap() -> Set<Advent2026Day03.Tree> {
        var trees = Set<Advent2026Day03.Tree>()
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

// MARK: Tree
extension Advent2026Day03 {
    package struct Tree: Sendable, Hashable {
        package let x:Int
        package let y:Int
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