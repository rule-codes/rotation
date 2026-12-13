#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Rotation
    import Testing

    extension Allocations {
        @Test
        func `Rotation plane encode by hand`() throws(Rotation<3, Double>.Error) {
            let plane = try Self.plane()
            let encoder = JSONEncoder()
            Self.record("Rotation.Plane.encode(to:)", expected: 11) {
                do { Benchmark.consume(try encoder.encode(plane)) } catch {}
            }
        }

        @Test
        func `Rotation plane decode by hand`() throws(Rotation<3, Double>.Error) {
            let plane = try Self.plane()
            let data: Data?
            do { data = try JSONEncoder().encode(plane) } catch { data = nil }
            guard let encoded = data else {
                Issue.record("Rotation.Plane does not encode")
                return
            }
            let decoder = JSONDecoder()
            Self.record("Rotation.Plane.init(from:)", expected: 13) {
                do { Benchmark.consume(try decoder.decode(Rotation<3, Double>.Plane.self, from: encoded)) } catch {}
            }
        }
    }
#endif
