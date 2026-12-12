#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Rotation
    import Testing

    extension Allocations {
        static let plane = try! Rotation<3, Double>.Plane(
            first: .primary,
            second: .secondary,
            angle: Angle.Radian.Value(_unchecked: 0.5)
        )
        static let planes = [Self.plane]
        static let rotation = Rotation<3, Double>(planes: Self.planes)

        @Test
        func `Rotation plane init by hand`() {
            Self.record("Rotation.Plane.init(first:second:angle:)", expected: 0) {
                Benchmark.consume(
                    try? Rotation<3, Double>.Plane(
                        first: .secondary,
                        second: .tertiary,
                        angle: Angle.Radian.Value(_unchecked: 0.25)
                    )
                )
            }
        }

        @Test
        func `Rotation plane inverse by hand`() {
            Self.record("Rotation.Plane.inverse", expected: 0) { Benchmark.consume(Self.plane.inverse) }
        }

        @Test
        func `Rotation identity by hand`() {
            Self.record("Rotation.identity", expected: 0) { Benchmark.consume(Rotation<3, Double>.identity) }
        }

        @Test
        func `Rotation init planes by hand`() {
            Self.record("Rotation.init(planes:)", expected: 0) {
                Benchmark.consume(Rotation<3, Double>(planes: Self.planes))
            }
        }

        @Test
        func `Rotation init plane by hand`() {
            Self.record("Rotation.init(_:)", expected: 1) { Benchmark.consume(Rotation<3, Double>(Self.plane)) }
        }

        @Test
        func `Rotation followed by hand`() {
            Self.record("Rotation.followed(by:)", expected: 1) {
                Benchmark.consume(Self.rotation.followed(by: Self.rotation))
            }
        }

        @Test
        func `Rotation inverse by hand`() {
            Self.record("Rotation.inverse", expected: 1) { Benchmark.consume(Self.rotation.inverse) }
        }
    }
#endif
