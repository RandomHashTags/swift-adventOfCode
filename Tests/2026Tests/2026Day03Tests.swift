
import AOC2026
import Testing

@Suite
struct Tests2026Day03 {
}

// MARK: part 1
extension Tests2026Day03 {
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
        #expect(result.gridAlignedSquaresInMap == 1)

        result = Advent2026Day03.solve(map:
"""
.#..#
.....
.....
.#..#
.....
""")
        #expect(result.gridAlignedSquaresInMap == 1)

        result = Advent2026Day03.solve(map:
"""
.....
.....
.##..
.##..
.....
""")
        #expect(result.gridAlignedSquaresInMap == 1)

        result = Advent2026Day03.solve(map:
"""
#..#
.##.
.##.
#..#
""")
        #expect(result.gridAlignedSquaresInMap == 2)

        result = Advent2026Day03.solve(map:
"""
#...#
.....
..#.#
.....
#.#.#
""")
        #expect(result.gridAlignedSquaresInMap == 2)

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
        #expect(result.gridAlignedSquaresInMap == 2)

        result = Advent2026Day03.solve(map:
"""
.##..
.##.#
.....
#.##.
..##.
""")
        #expect(result.gridAlignedSquaresInMap == 2)

        result = Advent2026Day03.solve(map:
"""
#.#.#
.....
#.#.#
.....
#.#.#
""")
        #expect(result.gridAlignedSquaresInMap == 5)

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
        #expect(result.gridAlignedSquaresInMap == 30)
    }
}

// MARK: part 2
extension Tests2026Day03 {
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
            countRotated: true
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
            countRotated: true
        )
        #expect(result == 1)

        return;

        result = Advent2026Day03.squaresInMap(
            map:
"""
..#..
.....
#...#
.....
..#..
""",
            countRotated: true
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
            countRotated: true
        )
        #expect(result == 1)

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
            countRotated: true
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
            countRotated: true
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
            countRotated: true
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
            countRotated: true
        )
        #expect(result == 196)
    }
}