#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Rotation
    import Testing

    extension Allocations {
        static func plane() throws(Rotation<3, Double>.Error) -> Rotation<3, Double>.Plane {
            try Rotation<3, Double>.Plane(
                first: .primary,
                second: .secondary,
                angle: Angle.Radian.Value(_unchecked: 0.5)
            )
        }

        @Test
        func `Rotation plane init by hand`() {
            Self.record("Rotation.Plane.init(first:second:angle:)", expected: 0) {
                do throws(Rotation<3, Double>.Error) {
                    Benchmark.consume(
                        try Rotation<3, Double>.Plane(
                            first: .secondary,
                            second: .tertiary,
                            angle: Angle.Radian.Value(_unchecked: 0.25)
                        )
                    )
                } catch {}
            }
        }

        @Test
        func `Rotation plane inverse by hand`() throws(Rotation<3, Double>.Error) {
            let plane = try Self.plane()
            Self.record("Rotation.Plane.inverse", expected: 0) { Benchmark.consume(plane.inverse) }
        }

        @Test
        func `Rotation identity by hand`() {
            Self.record("Rotation.identity", expected: 0) { Benchmark.consume(Rotation<3, Double>.identity) }
        }

        @Test
        func `Rotation init planes by hand`() throws(Rotation<3, Double>.Error) {
            let planes = [try Self.plane()]
            Self.record("Rotation.init(planes:)", expected: 0) {
                Benchmark.consume(Rotation<3, Double>(planes: planes))
            }
        }

        @Test
        func `Rotation init plane by hand`() throws(Rotation<3, Double>.Error) {
            let plane = try Self.plane()
            Self.record("Rotation.init(_:)", expected: 1) { Benchmark.consume(Rotation<3, Double>(plane)) }
        }

        @Test
        func `Rotation followed by hand`() throws(Rotation<3, Double>.Error) {
            let rotation = Rotation<3, Double>(planes: [try Self.plane()])
            Self.record("Rotation.followed(by:)", expected: 1) {
                Benchmark.consume(rotation.followed(by: rotation))
            }
        }

        @Test
        func `Rotation inverse by hand`() throws(Rotation<3, Double>.Error) {
            let rotation = Rotation<3, Double>(planes: [try Self.plane()])
            Self.record("Rotation.inverse", expected: 1) { Benchmark.consume(rotation.inverse) }
        }
    }
#endif
