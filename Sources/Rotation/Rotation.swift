@frozen public struct Rotation<let N: Int, Scalar: BinaryFloatingPoint> {
    public let planes: [Plane]
    public init(planes: [Plane]) { self.planes = planes }
}

extension Rotation {
    public static var identity: Self { Self(planes: []) }

    public func followed(by other: Self) -> Self { Self(planes: planes + other.planes) }
    public var inverse: Self {
        var inverted: [Plane] = []
        inverted.reserveCapacity(planes.count)
        var index = planes.endIndex
        while index > planes.startIndex {
            index -= 1
            inverted.append(planes[index].inverse)
        }
        return Self(planes: inverted)
    }
}

extension Rotation: Equatable {}
extension Rotation: Hashable where Scalar: Hashable {}
extension Rotation: Sendable where Scalar: Sendable {}

#if !hasFeature(Embedded)
    extension Rotation: Encodable where Scalar: Encodable {}
    extension Rotation: Decodable where Scalar: Decodable {}
#endif

extension Rotation {
    public init(_ plane: Plane) { self.init(planes: [plane]) }
}
