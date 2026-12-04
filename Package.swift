// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "point",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Point", targets: ["Point"])],
    traits: [
        .trait(name: "Tagged", description: "Tagged integration"),
        .trait(name: "Affine", description: "Affine integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/displacement", branch: "main"),
        .package(url: "https://github.com/rule-codes/coordinate", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/affine",
            branch: "main",
            traits: [.trait(name: "Tagged", condition: .when(traits: ["Affine"])), .trait(name: "Vector", condition: .when(traits: ["Affine"]))]
        ),
        .package(url: "https://github.com/rule-codes/vector", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
    ],
    targets: [
        .target(
            name: "Point",
            dependencies: [
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Displacement", package: "displacement"),
                .product(name: "Coordinate", package: "coordinate"),
                .product(name: "Affine", package: "affine"),
                .product(name: "Vector", package: "vector"),
                .product(name: "Ordinal", package: "ordinal"),
            ]
        ),
        .testTarget(
            name: "Point Tests",
            dependencies: [
                .target(name: "Point"),
                .product(name: "Tagged", package: "tagged"),
            ]
        ),
        .testTarget(
            name: "Point Affine Tests",
            dependencies: [
                .target(name: "Point"),
                .product(name: "Affine", package: "affine"),
                .product(name: "Displacement", package: "displacement"),
                .product(name: "Coordinate", package: "coordinate"),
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
