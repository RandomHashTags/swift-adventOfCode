
import AOC2026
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