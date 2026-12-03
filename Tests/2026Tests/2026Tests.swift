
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

// MARK: day03 part1
extension Tests2026 {
    @Test
    func day03Part1() {
        var result = Advent2026Day03.solve(map:
"""
#...#
.....
.....
.....
#...#
""")
        #expect(result.evenlySpacedSquaresInMap == 1)

        result = Advent2026Day03.solve(map:
"""
.#..#
.....
.....
.#..#
.....
""")
        #expect(result.evenlySpacedSquaresInMap == 1)

        result = Advent2026Day03.solve(map:
"""
.....
.....
.##..
.##..
.....
""")
        #expect(result.evenlySpacedSquaresInMap == 1)

        result = Advent2026Day03.solve(map:
"""
#..#
.##.
.##.
#..#
""")
        #expect(result.evenlySpacedSquaresInMap == 2)

        result = Advent2026Day03.solve(map:
"""
#...#
.....
..#.#
.....
#.#.#
""")
        #expect(result.evenlySpacedSquaresInMap == 2)

        result = Advent2026Day03.solve(map:
"""
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
""")
        #expect(result.evenlySpacedSquaresInMap == 2)

        result = Advent2026Day03.solve(map:
"""
.##..
.##.#
.....
#.##.
..##.
""")
        #expect(result.evenlySpacedSquaresInMap == 2)

        result = Advent2026Day03.solve(map:
"""
#.#.#
.....
#.#.#
.....
#.#.#
""")
        #expect(result.evenlySpacedSquaresInMap == 5)

        result = Advent2026Day03.solve(map:
"""
#####
#####
#####
#####
#####
""")
/*
##### // 10
##### // 9
##### // 7
##### // 4
##### // 0
*/
        #expect(result.evenlySpacedSquaresInMap == 30)
    }
}

// MARK: day03 part2
extension Tests2026 {
    @Test
    func day03Part2() {
        var result = Advent2026Day03.squaresInMap(
            map:
"""
#...#
.....
.....
.....
#...#
""",
            evenlySpaced: false
        )
        #expect(result == 1)

        result = Advent2026Day03.squaresInMap(
            map:
"""
.#...
....#
.....
#....
...#.
""",
            evenlySpaced: false
        )
        #expect(result == 1)

        result = Advent2026Day03.squaresInMap(
            map:
"""
..#..
.....
#...#
.....
..#..
""",
            evenlySpaced: false
        )
        #expect(result == 1)

        result = Advent2026Day03.squaresInMap(
            map:
"""
....#..
.......
#......
.......
......#
.......
..#....
""",
            evenlySpaced: false
        )
        #expect(result == 1)

        return;

        result = Advent2026Day03.squaresInMap(
            map:
"""
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
""",
            evenlySpaced: false
        )
        #expect(result == 6)

        result = Advent2026Day03.squaresInMap(
            map:
"""
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
""",
            evenlySpaced: false
        )
        #expect(result == 6)

        result = Advent2026Day03.squaresInMap(
            map:
"""
#.###
.##.#
##.##
.#.#.
.##.#
""",
            evenlySpaced: false
        )
        #expect(result == 5)

        result = Advent2026Day03.squaresInMap(
            map:
"""
#######
#######
#######
#######
#######
#######
#######
""",
            evenlySpaced: false
        )
        #expect(result == 196)
    }
}