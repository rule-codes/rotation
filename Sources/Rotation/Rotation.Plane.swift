public import Angle
public import Axis

extension Rotation {
    public struct Plane {
        public let first: Axis<N>
        public let second: Axis<N>
        public let angle: Angle.Radian.Value<Scalar>

        public init(first: Axis<N>, second: Axis<N>, angle: Angle.Radian.Value<Scalar>) throws(Error) {
            guard first.underlying >= 0, first.underlying < N,
                second.underlying >= 0, second.underlying < N
            else { throw .invalidAxis }
            guard first != second else { throw .coincidentAxes }
            guard angle.underlying.isFinite else { throw .nonfiniteAngle }
            self.first = first
            self.second = second
            self.angle = Angle.Radian.Value(_unchecked: angle.underlying == 0 ? 0 : angle.underlying)
        }
    }
}

extension Rotation.Plane: Equatable {}
extension Rotation.Plane: Hashable where Scalar: Hashable {}
extension Rotation.Plane: Sendable where Scalar: Sendable {}

#if !hasFeature(Embedded)
    extension Rotation.Plane {
        private enum CodingKeys: String, CodingKey { case first, second, angle }
    }
    extension Rotation.Plane: Encodable where Scalar: Encodable {
        public func encode(to encoder: any Encoder) throws {
            var c = encoder.container(keyedBy: CodingKeys.self)
            try c.encode(first.underlying, forKey: .first)
            try c.encode(second.underlying, forKey: .second)
            try c.encode(angle.underlying, forKey: .angle)
        }
    }
    extension Rotation.Plane: Decodable where Scalar: Decodable {
        public init(from decoder: any Decoder) throws {
            let c = try decoder.container(keyedBy: CodingKeys.self)
            let first = try c.decode(Int.self, forKey: .first)
            let second = try c.decode(Int.self, forKey: .second)
            let angle = try c.decode(Scalar.self, forKey: .angle)
            do { try self.init(first: Axis.init(Ordinal(UInt(bitPattern: first))), second: Axis.init(Ordinal(UInt(bitPattern: second))), angle: Angle.Radian.Value(_unchecked: angle)) } catch {
                throw DecodingError.dataCorrupted(
                    .init(
                        codingPath: decoder.codingPath,
                        debugDescription: "A rotation plane requires distinct valid axes and a finite angle"
                    )
                )
            }
        }
    }
#endif

extension Rotation.Plane {
    private init(validatedFirst: Axis<N>, second: Axis<N>, angle: Scalar) {
        self.first = validatedFirst
        self.second = second
        self.angle = Angle.Radian.Value(_unchecked: angle == 0 ? 0 : angle)
    }
}

extension Rotation.Plane {
    public var inverse: Self {
        Self(validatedFirst: first, second: second, angle: -angle.underlying)
    }
}
