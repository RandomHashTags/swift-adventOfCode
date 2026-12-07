
import Utilities

//let solutionDay01:Advent2026Day01? = try await printSolution()
//let solutionDay02:Advent2026Day02? = try await printSolution()
//let solutionDay03:Advent2026Day03? = try await printSolution()
//let solutionDay04:Advent2026Day04? = try await printSolution()
//let solutionDay05:Advent2026Day05? = try await printSolution()
let solutionDay06:Advent2026Day06? = try await printSolution()
//let solutionDay07:Advent2026Day07? = try await printSolution()
//let solutionDay08:Advent2026Day08? = try await printSolution()
//let solutionDay09:Advent2026Day09? = try await printSolution()
//let solutionDay10:Advent2026Day10? = try await printSolution()
//let solutionDay11:Advent2026Day11? = try await printSolution()
//let solutionDay12:Advent2026Day12? = try await printSolution()

func printSolution<T: AdventDayProtocol>() async throws(AdventError) -> T? {
    let solution = try await T.solve()

    #if DEBUG
    print("AOC\(T.year) (debug): solution to \(T.day) took \(solution.elapsed): \(solution.prettyDescription())")
    #else
    print("AOC\(T.year) (release): solution to \(T.day) took \(solution.elapsed): \(solution.prettyDescription())")
    #endif

    return nil
}