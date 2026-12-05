
import struct FoundationEssentials.Data
import OrderedCollections
import Utilities

package struct Advent2026Day04: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day4 }
}

// MARK: solve
extension Advent2026Day04 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        guard let string = String(data: data, encoding: .utf8) else { throw .malformedData }
        let now = ContinuousClock.now
        let (part1, part2) = (solvePart1(barcodeList: string), solvePart2(barcodeList: string))
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            part1: part1,
            part2: part2
        )
    }

    package static func solvePart1(barcodeList: String) -> Int {
        var fewestInstructionsRequiredToReprint = 0
        var startIndex = barcodeList.startIndex
        var reprintedBarcode = [Color]()
        var colorIndexes = [Color:Set<Int>]()
        var uniqueColors = Set<Color>()
        while startIndex < barcodeList.endIndex {
            let char = barcodeList[startIndex]
            if let color = Color(rawValue: char) {
                if !reprintedBarcode.isEmpty || color != .illegible {
                    colorIndexes[color, default: []].insert(reprintedBarcode.count)
                    reprintedBarcode.append(color)
                    uniqueColors.insert(color)
                }
            } else if char == "\n" {
                uniqueColors.remove(.illegible)
                if uniqueColors.count <= 1 {
                    fewestInstructionsRequiredToReprint += 1
                } else {
                    while reprintedBarcode.last == .illegible {
                        reprintedBarcode.removeLast()
                    }
                    var i = 0
                    while i < reprintedBarcode.count {
                        if reprintedBarcode[i] == .illegible {
                            let nextIndex = i+1
                            if nextIndex < reprintedBarcode.count && reprintedBarcode[nextIndex] == .illegible {
                                reprintedBarcode.remove(at: i)
                                i -= 1
                            }
                        }
                        i += 1
                    }
                    // optimize duplicate runs
                    if let firstColor = reprintedBarcode.first,
                        let firstColorReappearance = reprintedBarcode[1...].firstIndex(of: firstColor)
                    {
                        var canOptimize = false
                        for offset in 1..<firstColorReappearance {
                            if firstColorReappearance + offset < reprintedBarcode.count && reprintedBarcode[offset] == reprintedBarcode[firstColorReappearance+offset] {
                                canOptimize = true
                            } else {
                                canOptimize = false
                                break
                            }
                        }
                        if canOptimize {
                            while reprintedBarcode.count > firstColorReappearance {
                                reprintedBarcode.removeLast()
                            }
                        }
                    }
                    fewestInstructionsRequiredToReprint += max(1, reprintedBarcode.count)
                }
                reprintedBarcode.removeAll(keepingCapacity: true)
                colorIndexes.removeAll(keepingCapacity: true)
                uniqueColors.removeAll(keepingCapacity: true)
            }
            startIndex = barcodeList.index(startIndex, offsetBy: 1, limitedBy: barcodeList.endIndex) ?? barcodeList.endIndex
        }
        return fewestInstructionsRequiredToReprint
    }
    package static func solvePart2(barcodeList: String) -> Int {
        return 0
    }
}

// MARK: Color
extension Advent2026Day04 {
    enum Color: Character {
        case red = "r"
        case orange = "o"
        case yellow = "y"
        case green = "g"
        case blue = "b"
        case violet = "v"
        case illegible = "?"
    }
}

// MARK: Solution
extension Advent2026Day04 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:Int
        package let part2:Int

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: \(part2))"
        }
    }
}