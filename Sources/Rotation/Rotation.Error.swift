extension Rotation {
    @frozen public enum Error: Swift::Error, Equatable, Sendable {
        case invalidAxis
        case coincidentAxes
        case nonfiniteAngle
    }
}
