import Foundation
import Rotation
import Testing

enum `Rotation Tests` {}

extension `Rotation Tests` {
    @Suite struct `Proper rotation contracts` {
        @Test func `Composition preserves plane order and inverse reverses it`() throws {
            let xy = try Rotation<3, Double>.Plane(first: .primary, second: .secondary, angle: .pi.half)
            let yz = try Rotation<3, Double>.Plane(first: .secondary, second: .tertiary, angle: .pi.quarter)
            let combined = Rotation(xy).followed(by: Rotation(yz))
            #expect(combined.planes == [xy, yz])
            #expect(combined.inverse.planes == [yz.inverse, xy.inverse])
            #expect(combined.inverse.inverse == combined)
            #expect(combined.followed(by: .identity) == combined)
            #expect(Rotation<3, Double>.identity.followed(by: combined) == combined)
        }

        @Test func `Invalid axes and nonfinite angles are rejected`() {
            #expect(throws: Rotation<2, Double>.Error.coincidentAxes) {
                try Rotation<2, Double>.Plane(first: .primary, second: .primary, angle: .zero)
            }
            #expect(throws: Rotation<2, Double>.Error.invalidAxis) {
                try Rotation<2, Double>.Plane(first: Axis(_unchecked: (), ordinal: Ordinal(UInt(bitPattern: -1))), second: .secondary, angle: .zero)
            }
            #expect(throws: Rotation<2, Double>.Error.nonfiniteAngle) {
                try Rotation<2, Double>.Plane(first: .primary, second: .secondary, angle: Angle.Radian.Value(_unchecked: .infinity))
            }
        }

        @Test func `Identity supports zero and one dimensions`() {
            #expect(Rotation<0, Double>.identity.planes.isEmpty)
            #expect(Rotation<1, Double>.identity.planes.isEmpty)
        }

        @Test func `Full turns retain their parameterization rather than collapsing equality`() throws {
            let rotation = Rotation(try Rotation<2, Double>.Plane(first: .primary, second: .secondary, angle: .pi.two))
            #expect(rotation != .identity)
            #expect(rotation.inverse.inverse == rotation)
            #expect(Set([rotation, rotation]).count == 1)
        }

        @Test func `Coding validates each plane`() throws {
            let rotation = Rotation(try Rotation<2, Double>.Plane(first: .primary, second: .secondary, angle: .pi.quarter))
            #expect(try JSONDecoder().decode(Rotation<2, Double>.self, from: JSONEncoder().encode(rotation)) == rotation)
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Rotation<2, Double>.self, from: Data(#"{"planes":[{"first":0,"second":0,"angle":1}]}"#.utf8))
            }
        }

        @Test(arguments: [
            (#"{"first":-1,"second":0,"angle":1}"#, "first"),
            (#"{"first":0,"second":2,"angle":1}"#, "second"),
            (#"{"first":0,"second":9223372036854775807,"angle":1}"#, "second"),
            (#"{"first":0,"second":0,"angle":1}"#, "second"),
            (#"{"first":0,"second":1,"angle":"inf"}"#, "angle"),
        ])
        func `A decoding error names the value that makes no plane`(_ json: String, _ key: String) throws {
            let decoder = JSONDecoder()
            decoder.nonConformingFloatDecodingStrategy = .convertFromString(positiveInfinity: "inf", negativeInfinity: "-inf", nan: "nan")
            let error = try #require(throws: DecodingError.self) {
                try decoder.decode(Rotation<2, Double>.Plane.self, from: Data(json.utf8))
            }
            guard case .dataCorrupted(let context) = error else {
                Issue.record(error)
                return
            }
            #expect(context.codingPath.map(\.stringValue) == [key])
        }
    }
}
