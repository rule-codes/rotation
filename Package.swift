// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "rotation",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Rotation", targets: ["Rotation"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/axis", branch: "main"),
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
    ],
    targets: [
        .target(
            name: "Rotation",
            dependencies: [
                .product(name: "Axis", package: "axis"),
                .product(name: "Angle", package: "angle"),
            ]
        ),
        .testTarget(
            name: "Rotation Tests",
            dependencies: [
                .target(name: "Rotation"),
                .product(name: "Angle", package: "angle"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
