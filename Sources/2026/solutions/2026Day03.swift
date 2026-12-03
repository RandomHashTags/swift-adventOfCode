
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
    package static func squaresInMap(
        map: String
    ) -> (aligned: Int, unaligned: Int) {
        let lines = map.split(separator: "\n")
        let lineCount = lines[0].count + 1
        var lineIndex = 0
        var alignedSquares = 0
        var unalignedSquares = 0
        for topLeftCornerIndex in map.indices {
            if map.isTree(topLeftCornerIndex) {
                alignedSquares += findGridAlignedSquares(
                    map: map,
                    lines: lines,
                    lineCount: lineCount,
                    lineIndex: lineIndex,
                    topLeftCornerIndex: topLeftCornerIndex
                )
                unalignedSquares += findRotatedSquares(
                    map: map,
                    lines: lines,
                    lineCount: lineCount,
                    lineIndex: lineIndex,
                    topLeftCornerIndex: topLeftCornerIndex
                )
            } else if map[topLeftCornerIndex] == "\n" {
                lineIndex += 1
            }
        }
        return (alignedSquares, unalignedSquares)
    }
}

// MARK: find aligned
extension Advent2026Day03 {
    package static func findGridAlignedSquares(
        map: String,
        lines: [Substring],
        lineCount: Int,
        lineIndex: Int,
        topLeftCornerIndex: String.Index
    ) -> Int {
        guard lineIndex != lines.count-1 else { return 0 }
        var squares = 0
        for offset in 1..<lineCount {
            let limit = map.index(before: map.index(map.startIndex, offsetBy: (lineIndex+1) * lineCount))
            guard let topRightCornerIndex = map.index(
                topLeftCornerIndex,
                offsetBy: offset,
                limitedBy: limit
            ) else { continue }

            guard map.isTree(topRightCornerIndex) else { continue }
            // 2 corners detected
            //print("has topRightCornerIndex;lineCount=\(lineCount);offset=\(offset)")

            guard map.isSquare(
                offset: lineCount * offset,
                topLeftCornerIndex: topLeftCornerIndex,
                topRightCornerIndex: topRightCornerIndex
            ) else {
                continue
            }
            squares += 1
        }
        //print("lineIndex=\(lineIndex);squares=\(squares)")
        return squares
    }
}

// MARK: find rotated
extension Advent2026Day03 {
    package static func findRotatedSquares(
        map: String,
        lines: [Substring],
        lineCount: Int,
        lineIndex: Int,
        topLeftCornerIndex: String.Index
    ) -> Int {
        guard lineIndex != lines.count-1 else { return 0 }
        var squares = 0
        for offset in 1..<lineCount {
            let rotationOffset = lineCount + 1
            guard let topRightCornerIndex = map.index(
                topLeftCornerIndex,
                offsetBy: rotationOffset * offset,
                limitedBy: map.index(before: map.endIndex)
            ) else { continue }

            guard map.isTree(topRightCornerIndex) else { continue }
            // 2 corners detected
            //print("has topRightCornerIndex;lineCount=\(lineCount);offset=\(offset)")

            inner: for horizontalOffset in 1..<lines.count {
                guard map.isSquare(
                    offset: horizontalOffset * lineCount,
                    topLeftCornerIndex: topLeftCornerIndex,
                    topRightCornerIndex: topRightCornerIndex
                ) else {
                    continue
                }
                squares += 1
                break inner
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
        offset: Int,
        topLeftCornerIndex: String.Index,
        topRightCornerIndex: String.Index
    ) -> Bool {
        guard let bottomLeftCornerIndex = index(
            topLeftCornerIndex,
            offsetBy: offset,
            limitedBy: endIndex
        ), isTree(bottomLeftCornerIndex) else { return false }
        // 3 corners detected
        //print("has bottomLeftCornerIndex")

        guard let bottomRightCornerIndex = index(
            topRightCornerIndex,
            offsetBy: offset,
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
        package let gridAlignedSquaresInMap:Int
        package let gridUnalignedSquaresInMap:Int

        package func prettyDescription() -> String {
            return "(part1: \(gridAlignedSquaresInMap), part2: \(gridUnalignedSquaresInMap))"
        }
    }
}