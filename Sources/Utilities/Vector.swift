
package struct Vector: Sendable, Hashable {
    package var x:Int
    package var y:Int

    package init(
        x: Int,
        y: Int
    ) {
        self.x = x
        self.y = y
    }

    package static func + (lhs: Self, rhs: Self) -> Self {
        .init(x: lhs.x + rhs.x, y: lhs.y + rhs.y)
    }

    package static func - (lhs: Self, rhs: Self) -> Self {
        .init(x: lhs.x - rhs.x, y: lhs.y - rhs.y)
    }
}