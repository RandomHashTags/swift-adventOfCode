
package protocol AdventDayProtocol: Sendable, ~Copyable {
    associatedtype Solution:SolutionProtocol & ~Copyable

    static var year: Int { get }
    static var day: DayOfAdvent { get }

    static func solve() async throws(AdventError) -> Solution
}