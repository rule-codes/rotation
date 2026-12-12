#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Rotation
    import Testing

    extension Allocations {
        static let encodedPlane = try! JSONEncoder().encode(Self.plane)

        @Test
        func `Rotation plane encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Rotation.Plane.encode(to:)", expected: 11) {
                Benchmark.consume(try? encoder.encode(Self.plane))
            }
        }

        @Test
        func `Rotation plane decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Rotation.Plane.init(from:)", expected: 13) {
                Benchmark.consume(try? decoder.decode(Rotation<3, Double>.Plane.self, from: Self.encodedPlane))
            }
        }
    }
#endif
