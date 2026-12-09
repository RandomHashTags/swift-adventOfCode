
import AOC2026
import FoundationEssentials
import Testing

@Suite
struct Tests2026 {
}

// MARK: day01
extension Tests2026 {
    @Test
    func day01() async throws {
        //let result = try await Advent2026Day01.solve()
    }
}

// MARK: day02
extension Tests2026 {
    @Test
    func day02() async throws {
        var result = Advent2026Day02.solve(instructions: "roygbv")
        #expect(result.distanceTraveled == 11)

        result = Advent2026Day02.solve(instructions: "vbgyor")
        #expect(result.distanceTraveled == 30)

        result = Advent2026Day02.solve(instructions: "vvvvvv")
        #expect(result.distanceTraveled == 35)

        result = Advent2026Day02.solve(instructions: "rybryb")
        #expect(result.rearrangedLongestDistanceTraveled == 32)

        result = Advent2026Day02.solve(instructions: "vrvbvg")
        #expect(result.rearrangedLongestDistanceTraveled == 33)

        result = Advent2026Day02.solve(instructions: "groovyyoyo")
        #expect(result.rearrangedLongestDistanceTraveled == 55)

        result = Advent2026Day02.solve(instructions: "roygbvroygbvroygbv")
        #expect(result.rearrangedLongestDistanceTraveled == 103)
    }
}

// MARK: day04
extension Tests2026 {
    @Test
    func day04() {
        var result = Advent2026Day04.solvePart1(barcodeList: "rgbrgbrgbr\n")
        #expect(result == 3)

        result = Advent2026Day04.solvePart1(barcodeList: "?rv\n")
        #expect(result == 2)

        result = Advent2026Day04.solvePart1(barcodeList: "o??v???y\n")
        #expect(result == 5)

        result = Advent2026Day04.solvePart1(barcodeList: "??bg?v??\n")
        #expect(result == 4)

        result = Advent2026Day04.solvePart1(barcodeList: "??b?????\n")
        #expect(result == 1)

        result = Advent2026Day04.solvePart1(barcodeList: "???\n")
        #expect(result == 1)
    }
}

// MARK: day05
extension Tests2026 {
    @Test
    func day05() {
        let buttons = [
            Advent2026Day05.MicrowaveButton(id: "9"),
            .init(id: "*9"),
            .init(id: "/2"),
            .init(id: "1->9"),
            .init(id: "oct"),
            .init(id: "bksp")
        ]
        var result = Advent2026Day05.solvePart1(buttons: buttons)
        #expect(result == 4268)

        result = Advent2026Day05.solvePart2(buttons: buttons)
        #expect(result == 35332647)
    }
}

// MARK: day06
extension Tests2026 {
    @Test
    func day06() {
        let lights = [
            7: Advent2026Day06.Light(line: "7-8\n"),
            6: Advent2026Day06.Light(line: "6-9,8\n"),
            1: Advent2026Day06.Light(line: "1-4,6\n"),
            5: Advent2026Day06.Light(line: "5-7,6,2\n"),
            9: Advent2026Day06.Light(line: "9-2,4\n"),
            3: Advent2026Day06.Light(line: "3-1\n"),
            8: Advent2026Day06.Light(line: "8-3\n"),
        ]
        var result = Advent2026Day06.solvePart1(lights: lights)
        #expect(result == 6)
    }
}

// MARK: day07
extension Tests2026 {
    @Test
    func day07() {
        /*var locations = [
            "A": Advent2026Day07.Location(line: "A is at 10606,13707"),
            "B": Advent2026Day07.Location(line: "B is +17,-161 from A"),
            "C": Advent2026Day07.Location(line: "C is -91,+60 from D"),
            "E": Advent2026Day07.Location(line: "E is at 10379,13888"),
            "G": Advent2026Day07.Location(line: "G is +0,-0 from H"),
            "SHOVEL": Advent2026Day07.Location(line: "SHOVEL is between F and C"),
            "F": Advent2026Day07.Location(line: "F is at 9960,13817"),
            "D": Advent2026Day07.Location(line: "D is between E and B"),
        ]
        var result = Advent2026Day07.solvePart1(locations: &locations)
        #expect(result == .init(x: 10185, y: 13797))*/
    }
}

// MARK: day08
extension Tests2026 {
    @Test
    func day08() {
        var result = Advent2026Day08.solvePart1(seed: "abcde", passwordStart: 60, passwordLength: 8)
        #expect(result == "dceacbed")

        result = Advent2026Day08.solvePart2(seed: "abcde", passwordStart: 60, passwordLength: 8)
        #expect(result == "edebcaac")
    }
}

// MARK: day09
extension Tests2026 {
    @Test
    func day09() {
        var result = Advent2026Day09.solvePart1(mainboard:
"""
...#..
......
F...F.
L..7..
......
...#..
""".data(using: .utf8)!)
        #expect(result == 290521)
    }
}