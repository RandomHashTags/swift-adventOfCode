
import struct FoundationEssentials.Data
import class FoundationEssentials.FileManager

package enum DayOfAdvent: Int, Sendable {
    case day1 = 0
    case day2
    case day3
    case day4
    case day5
    case day6
    case day7
    case day8
    case day9
    case day10
    case day11
    case day12
    case day13
    case day14
    case day15
    case day16
    case day17
    case day18
    case day19
    case day20
    case day21
    case day22
    case day23
    case day24
    case day25

    package func data(filePath: String) -> Data? {
        var path = filePath.split(separator: "/", omittingEmptySubsequences: false)
        var fileName = path.removeLast()
        fileName.removeLast(5) // "swift"
        fileName.append(contentsOf: "txt")
        path.removeLast() // "solutions" folder
        path.append("data")
        path.append(fileName)
        return FileManager.default.contents(atPath: path.joined(separator: "/"))
    }
}