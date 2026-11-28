
package protocol SolutionProtocol: Sendable, ~Copyable {
    var elapsed: ContinuousClock.Duration { get }

    func prettyDescription() -> String
}