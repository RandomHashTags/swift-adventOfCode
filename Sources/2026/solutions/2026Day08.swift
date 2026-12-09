
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day08: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day8 }
}

// MARK: solve
extension Advent2026Day08 {
    package static func solve() async throws(AdventError) -> Solution {
        let now = ContinuousClock.now
        let part1 = solvePart1(
            seed: "qkftmdcw",
            passwordStart: 1485,
            passwordLength: 16
        )
        let part2 = solvePart2()
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            part1: part1,
            part2: part2
        )
    }

    package static func solvePart1(
        seed: String,
        passwordStart: Int,
        passwordLength: Int
    ) -> String {
        let finalSeedLength = passwordStart + passwordLength
        var string = seed
        var stepNumber = 0
        while string.utf8Span.count < finalSeedLength {
            step(number: stepNumber, input: &string)
            stepNumber += 1
        }
        let passwordStartIndex = string.index(string.startIndex, offsetBy: passwordStart-1)
        let passwordEndIndex = string.index(passwordStartIndex, offsetBy: passwordLength)
        return String(string[passwordStartIndex..<passwordEndIndex])
    }
    private static func step(
        number: Int,
        input: inout String
    ) {
        let startIndex = input.index(input.startIndex, offsetBy: number)
        let endIndex = input.index(
            startIndex,
            offsetBy: number+1,
            limitedBy: input.endIndex
        ) ?? input.endIndex
        input += input[startIndex..<endIndex].reversed()
    }

    package static func solvePart2() -> Int {
        return 0
    }
}

// MARK: Solution
extension Advent2026Day08 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:String
        package let part2:Int

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: \(part2))"
        }
    }
}