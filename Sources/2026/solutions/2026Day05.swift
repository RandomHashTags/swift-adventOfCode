
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day05: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day5 }
}

// MARK: solve
extension Advent2026Day05 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        guard let string = String(data: data, encoding: .utf8) else { throw .malformedData }
        let buttons = string.split(separator: " ").compactMap({
            MicrowaveButton(id: $0[$0.index(after: $0.startIndex)..<$0.index(before: $0.endIndex)])
        })
        let now = ContinuousClock.now
        let part1 = solvePart1(buttons: buttons)
        let part2 = solvePart2(buttons: buttons)
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            part1: part1,
            part2: part2
        )
    }

    package static func solvePart1(buttons: [MicrowaveButton]) -> Int {
        var uniqueNumbers = Set<Int>()
        for button1 in buttons {
            for button2 in buttons {
                for button3 in buttons {
                    var microwave = Microwave()
                    microwave.press(button1)
                    microwave.press(button2)
                    microwave.press(button3)
                    uniqueNumbers.insert(microwave.currentValue)
                }
            }
        }
        // sum of every number reachable in at most three button presses
        return uniqueNumbers.reduce(0, +)
    }

    package static func solvePart2(buttons: [MicrowaveButton]) -> Int {
        var uniqueNumbers = Set<Int>()

        /*var microwave = Microwave()
        something(microwave: &microwave, buttons: buttons, uniqueNumbers: &uniqueNumbers)*/

        for button1 in buttons {
            for button2 in buttons {
                for button3 in buttons {
                    for button4 in buttons {
                        for button5 in buttons {
                            for button6 in buttons {
                                var microwave = Microwave()
                                microwave.pressPart2(button1)
                                uniqueNumbers.insert(microwave.currentValue)
                                microwave.pressPart2(button2)
                                uniqueNumbers.insert(microwave.currentValue)
                                microwave.pressPart2(button3)
                                uniqueNumbers.insert(microwave.currentValue)
                                microwave.pressPart2(button4)
                                uniqueNumbers.insert(microwave.currentValue)
                                microwave.pressPart2(button5)
                                uniqueNumbers.insert(microwave.currentValue)
                                microwave.pressPart2(button6)
                                uniqueNumbers.insert(microwave.currentValue)
                            }
                        }
                    }
                }
            }
        }
        // sum of every number reachable in at most three button presses
        return uniqueNumbers.reduce(0, +)
    }
}

extension Advent2026Day05 {
    static func something(
        microwave: inout Microwave,
        buttons: [MicrowaveButton],
        uniqueNumbers: inout Set<Int>
    ) {
        while microwave.displayedValue.utf8Span.count <= 4 {
            for button in buttons {
                var microwave = microwave
                let pressedResult = microwave.pressedResult(button)
                if pressedResult.displayed.utf8Span.count <= 4 {
                    microwave.press(button)
                    uniqueNumbers.insert(microwave.currentValue)
                    something(
                        microwave: &microwave,
                        buttons: buttons,
                        uniqueNumbers: &uniqueNumbers
                    )
                }
            }
        }
    }
}

// MARK: microwave
extension Advent2026Day05 {
    package struct Microwave: Sendable {
        private(set) var displayedValue = "0"
        private(set) var currentValue = 0
    }
}

// MARK: press button
extension Advent2026Day05.Microwave {
    package mutating func press(_ button: Advent2026Day05.MicrowaveButton) {
        (displayedValue, currentValue) = pressedResult(button)
    }

    package mutating func pressPart2(_ button: Advent2026Day05.MicrowaveButton) {
        let pressedResult = pressedResult(button)
        if pressedResult.displayed.count > 4 {
            // do nothing
        } else {
            (displayedValue, currentValue) = pressedResult
        }
    }

    package func pressedResult(_ button: Advent2026Day05.MicrowaveButton) -> (displayed: String, newValue: Int) {
        var newDisplay:String
        switch button.action {
        case .append(let v):
            if currentValue == 0 {
                newDisplay = String(v)
            } else {
                newDisplay = displayedValue + String(v)
            }
        case .multiply(let v):
            newDisplay = String(currentValue * v)
        case .divide(let v):
            newDisplay = String(currentValue / v)
        case .replaceAll(let target, let replacement):
            newDisplay = displayedValue.replacing(target, with: replacement)
        case .replaceDisplayedWithOctal:
            newDisplay = String(currentValue, radix: 8)
        case .backspace:
            newDisplay = displayedValue
            newDisplay.removeLast()
        }
        let newValue:Int
        if let v = newDisplay.int() {
            newValue = v
        } else {
            newDisplay = "0"
            newValue = 0
        }
        return (newDisplay, newValue)
    }
}

// MARK: microwave button
extension Advent2026Day05 {
    package struct MicrowaveButton: Sendable {
        package let id:String // aka label/name
        package let action:Action
        
        package init(id: some StringProtocol) {
            if id.first == "*" {
                action = .multiply(id[id.index(after: id.startIndex)...].int()!)
            } else if id.first == "/" {
                action = .divide(id[id.index(after: id.startIndex)...].int()!)
            } else if id == "oct" {
                action = .replaceDisplayedWithOctal
            } else if id == "bksp" {
                action = .backspace
            } else if id.contains("->") {
                let values = id.split(separator: "->")
                action = .replaceAll(String(values.first!), with: String(values.last!))
            } else if let value = id.int() {
                action = .append(value)
            } else {
                fatalError("unsupported: \(id)")
            }
            self.id = String(id)
        }
    }
}

// MARK: microwave button action
extension Advent2026Day05.MicrowaveButton {
    package enum Action: Sendable {
        case append(Int)
        case multiply(Int)
        case divide(Int) // rounded down
        case replaceAll(String, with: String)
        case replaceDisplayedWithOctal
        case backspace // remove last digit of the displayed value
    }
}

// MARK: extensions
extension StringProtocol {
    func int() -> Int? {
        return Int(self)
    }
}

// MARK: Solution
extension Advent2026Day05 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:Int
        package let part2:Int

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: \(part2))"
        }
    }
}