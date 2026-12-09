
import struct FoundationEssentials.Data
import Utilities

package struct Advent2026Day09: AdventDayProtocol {
    package static var year: Int { 2026 }
    package static var day: DayOfAdvent { .day9 }
}

// MARK: solve
extension Advent2026Day09 {
    package static func solve() async throws(AdventError) -> Solution {
        guard let data = Self.day.data(filePath: #filePath) else { throw .missingDataFile }
        let now = ContinuousClock.now
        let part1 = solvePart1(mainboard: data)
        let elapsed = ContinuousClock.now - now
        return .init(
            elapsed: elapsed,
            part1: part1
        )
    }

    package static func solvePart1(mainboard: Data) -> Int {
        var (tiles, maxX, maxY) = loadTiles(mainboard: mainboard)
        return solvePart1(tiles: &tiles, maxX: maxX, maxY: maxY)
    }

    package static func solvePart1(
        tiles: inout [Vector:Tile],
        maxX: Int,
        maxY: Int
    ) -> Int {
        deduceTiles(
            tiles: &tiles,
            maxX: maxX,
            maxY: maxY
        )
        return tiles.printTime()
    }
}

// MARK: load tiles
extension Advent2026Day09 {
    package static func loadTiles(mainboard: Data) -> (tiles: [Vector:Tile], maxX: Int, maxY: Int) {
        var tiles = [Vector:Tile]()
        var maxX = 0
        var maxY = 0
        var x = 0
        var y = 0
        for byte in mainboard {
            if byte == 10 { // \n
                maxX = max(x-1, maxX)
                maxY = y
                x = 0
                y += 1
            } else if let tileType = TileType(rawValue: Character(UnicodeScalar(byte))) {
                let position = Vector(x: x, y: y)
                let tile = Tile(
                    position: position,
                    type: tileType
                )
                tiles[position] = tile
                x += 1
            } else {
                fatalError("unsupported: \(byte)")
            }
        }
        return (tiles, maxX, maxY)
    }
}

// MARK: deduce tiles
extension Advent2026Day09 {
    package static func deduceTiles(
        tiles: inout [Vector:Tile],
        maxX: Int,
        maxY: Int
    ) {
        let topLeftPosition = Vector(x: 0, y: 0)
        tiles[topLeftPosition]!.type = .cornerBelowRight
        var pendingPositions = Set<Vector>()
        for (tilePosition, tile) in tiles {
            guard tile.type != .damagedTrace else { continue }
            pendingPositions.insert(tilePosition + .init(x: 0, y: 1))
            pendingPositions.insert(tilePosition + .init(x: 0, y: -1))
            pendingPositions.insert(tilePosition + .init(x: 1, y: 0))
            pendingPositions.insert(tilePosition + .init(x: -1, y: 0))
        }
        while !pendingPositions.isEmpty {
            let targetPosition = pendingPositions.removeFirst()
            guard var tile = tiles[targetPosition] else { continue }
            let allowedNeighbors = tile.allowedNeighborTraces(
                maxX: maxX,
                maxY: maxY,
                tiles: tiles
            )
        }
    }
}

// MARK: print time
extension [Vector:Advent2026Day09.Tile] {
    func printTime() -> Int {
        return values.reduce(0, { $0 + $1.microsecondsToPrint() })
    }
}

// MARK: Type
extension Advent2026Day09 {
    package struct Tile: Sendable, Hashable {
        let position:Vector
        fileprivate(set) var type:TileType

        func microsecondsToPrint() -> Int {
            let base = type.baseMicrosecondsToPrint
            let positionFactor = (1000 * position.x) + position.y + 1
            return base * positionFactor
        }

        func allowedNeighborTraces(
            maxX: Int,
            maxY: Int,
            tiles: [Vector:Tile]
        ) -> (top: Set<TileType>, bottom: Set<TileType>, left: Set<TileType>, right: Set<TileType>) {
            var top = Set<TileType>()
            var bottom = Set<TileType>()
            var left = Set<TileType>()
            var right = Set<TileType>()
            var all:Set<TileType> = [
                .verticalTrace,
                .horizontalTrace,
                .cornerBelowRight,
                .cornerBelowLeft,
                .cornerAboveRight,
                .cornerAboveLeft,
            ]
            if position.y == 0 {
                all.remove(.cornerAboveRight)
                all.remove(.cornerAboveLeft)
            } else if position.y == maxY {
                all.remove(.cornerBelowRight)
                all.remove(.cornerBelowLeft)
            }
            switch type {
            case .obstruction:
                top = all
                bottom = all
                left = all
                right = all
            case .damagedTrace:
                top = all
                bottom = all
                left = all
                right = all
            case .verticalTrace:
                top = all
                bottom = all
            case .horizontalTrace:
                left = all
                right = all
            case .cornerBelowRight:
                bottom = all
                right = all
            case .cornerBelowLeft:
                bottom = all
                left = all
            case .cornerAboveLeft:
                top = all
                left = all
            case .cornerAboveRight:
                top = all
                right = all
            }
            return (top, bottom, left, right)
        }
    }
}

// MARK: TileType
extension Advent2026Day09 {
    package enum TileType: Character, Sendable {
        case obstruction = "#"
        case damagedTrace = "."
        case verticalTrace = "|"
        case horizontalTrace = "-"
        case cornerBelowRight = "F"
        case cornerBelowLeft = "7"
        case cornerAboveRight = "L"
        case cornerAboveLeft = "J"

        var baseMicrosecondsToPrint: Int {
            switch self {
            case .obstruction: 0
            case .damagedTrace: 0
            case .verticalTrace: 2
            case .horizontalTrace: 3
            case .cornerBelowRight: 5
            case .cornerBelowLeft: 7
            case .cornerAboveRight: 11
            case .cornerAboveLeft: 13
            }
        }
    }
}

// MARK: Solution
extension Advent2026Day09 {
    package struct Solution: SolutionProtocol, ~Copyable {
        package let elapsed:ContinuousClock.Duration
        package let part1:Int

        package func prettyDescription() -> String {
            return "(part1: \(part1), part2: Y)"
        }
    }
}