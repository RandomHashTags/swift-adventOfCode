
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
        let seed = "qkftmdcw"
        let passwordStart = 1485
        let passwordLength = 16
        let part1 = solvePart1(
            seed: seed,
            passwordStart: passwordStart,
            passwordLength: passwordLength
        )
        let part2 = solvePart2(
            seed: seed,
            passwordStart: passwordStart,
            passwordLength: passwordLength
        )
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
            string += step(
                startIndexOffset: stepNumber,
                endIndexOffset: stepNumber+1,
                input: string
            )
            stepNumber += 1
        }
        let passwordStartIndex = string.index(string.startIndex, offsetBy: passwordStart-1)
        let passwordEndIndex = string.index(passwordStartIndex, offsetBy: passwordLength)
        return String(string[passwordStartIndex..<passwordEndIndex])
    }
    private static func step(
        startIndexOffset: Int,
        endIndexOffset: Int,
        input: String
    ) -> ReversedCollection<Substring> {
        let startIndex = input.index(input.startIndex, offsetBy: startIndexOffset)
        let endIndex = input.index(
            startIndex,
            offsetBy: endIndexOffset,
            limitedBy: input.endIndex
        ) ?? input.endIndex
        return input[startIndex..<endIndex].reversed()
    }

    package static func solvePart2(
        seed: String,
        passwordStart: Int,
        passwordLength: Int
    ) -> String {
        return ""

        var finalSeedLength = passwordStart + passwordLength + 100_000_000_000_000
        var string = seed
        var stepNumber = 0
        while !Task.isCancelled, finalSeedLength > 0 {
            string += step(
                startIndexOffset: 0,
                endIndexOffset: stepNumber+1,
                input: string
            )
            stepNumber += 1
            finalSeedLength -= stepNumber
            //print("solvePart2;stepNumber=\(stepNumber);finalSeedLength=\(finalSeedLength);string=\(string)")
            let kept = string.utf8Span.count - stepNumber
            if kept > passwordLength {
                string = String(string.reversed().prefix(kept).reversed())
            }
        }
        let passwordStartIndex = string.startIndex
        let passwordEndIndex = string.index(passwordStartIndex, offsetBy: passwordLength)
        return String(string[passwordStartIndex..<passwordEndIndex])
    }
}

// MARK: Solution
extension Advent2026Day08 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:String
        package let part2:String

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: \(part2))"
        }
    }
}