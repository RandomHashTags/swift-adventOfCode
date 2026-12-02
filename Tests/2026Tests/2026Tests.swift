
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