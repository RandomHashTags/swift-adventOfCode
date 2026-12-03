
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
        let evenlySpacedSquaresInMap = squaresInMap(map: map, evenlySpaced: true)
        return .init(
            elapsed: elapsed,
            evenlySpacedSquaresInMap: evenlySpacedSquaresInMap
        )
    }
    package static func squaresInMap(
        map: String,
        evenlySpaced: Bool
    ) -> Int {
        let lines = map.split(separator: "\n")
        let lineCount = lines[0].count + 1
        var lineIndex = 0
        var evenlySpacedSquaresInMap = 0
        for topLeftCornerIndex in map.indices {
            if map.isTree(topLeftCornerIndex) {
                evenlySpacedSquaresInMap += findSquares(
                    map: map,
                    lines: lines,
                    lineCount: lineCount,
                    lineIndex: lineIndex,
                    topLeftCornerIndex: topLeftCornerIndex,
                    evenlySpaced: evenlySpaced
                )
            } else if map[topLeftCornerIndex] == "\n" {
                lineIndex += 1
            }
        }
        return evenlySpacedSquaresInMap
    }
    private static func findSquares(
        map: String,
        lines: [Substring],
        lineCount: Int,
        lineIndex: Int,
        topLeftCornerIndex: String.Index,
        evenlySpaced: Bool
    ) -> Int {
        guard lineIndex != lines.count-1 else { return 0 }
        var squares = 0
        for offset in 1..<lineCount {
            let topRightCornerOffset:Int?
            if evenlySpaced {
                topRightCornerOffset = offset
            } else {
                topRightCornerOffset = map.nextTreeIndex(after: topLeftCornerIndex)
            }
            guard let topRightCornerOffset else { continue }

            let limit = evenlySpaced
                ? map.index(before: map.index(map.startIndex, offsetBy: (lineIndex+1) * lineCount))
                : map.endIndex
            guard let topRightCornerIndex = map.index(
                topLeftCornerIndex,
                offsetBy: topRightCornerOffset,
                limitedBy: limit
            ) else { continue }

            guard map.isTree(topRightCornerIndex) else { continue }
            // 2 corners detected
            //print("has topRightCornerIndex;lineCount=\(lineCount);offset=\(offset)")

            if evenlySpaced {
                guard map.isSquare(
                    horizontalOffset: lineCount * topRightCornerOffset,
                    topLeftCornerIndex: topLeftCornerIndex,
                    topRightCornerIndex: topRightCornerIndex
                ) else {
                    continue
                }
                squares += 1
            } else {
                for horizontalOffset in 1..<lines.count {
                    guard map.isSquare(
                        horizontalOffset: horizontalOffset * lineCount,
                        topLeftCornerIndex: topLeftCornerIndex,
                        topRightCornerIndex: topRightCornerIndex
                    ) else {
                        continue
                    }
                    squares += 1
                }
            }
        }
        //print("lineIndex=\(lineIndex);squares=\(squares)")
        return squares
    }
}

// MARK: string extensions
extension String {
    func isTree(_ index: String.Index) -> Bool {
        return self[index] == "#"
    }

    func isSquare(
        horizontalOffset: Int,
        topLeftCornerIndex: String.Index,
        topRightCornerIndex: String.Index
    ) -> Bool {
        guard let bottomLeftCornerIndex = index(
            topLeftCornerIndex,
            offsetBy: horizontalOffset,
            limitedBy: endIndex
        ), isTree(bottomLeftCornerIndex) else { return false }
        // 3 corners detected
        //print("has bottomLeftCornerIndex")

        guard let bottomRightCornerIndex = index(
            topRightCornerIndex,
            offsetBy: horizontalOffset,
            limitedBy: endIndex
        ) else { return false }
        return isTree(bottomRightCornerIndex)
    }

    /// - Returns: Offset of next tree from `index`.
    func nextTreeIndex(after index: String.Index) -> Int? {
        guard var i = self.index(index, offsetBy: 1, limitedBy: endIndex) else { return nil }
        var offset = 1
        while i < endIndex {
            if isTree(i) {
                return offset
            }
            if let next = self.index(i, offsetBy: 1, limitedBy: endIndex) {
                i = next
                offset += 1
            }
        }
        return nil
    }
}

// MARK: Solution
extension Advent2026Day03 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let evenlySpacedSquaresInMap:Int

        package func prettyDescription() -> String {
            return "(part1: \(evenlySpacedSquaresInMap), part2: Y)"
        }
    }
}