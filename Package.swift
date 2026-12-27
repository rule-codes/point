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
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
    ],
    targets: [
        .target(
            name: "Point",
            dependencies: [
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Tagged"])),
                .product(name: "Displacement", package: "displacement", condition: .when(traits: ["Affine"])),
                .product(name: "Coordinate", package: "coordinate", condition: .when(traits: ["Affine"])),
                .product(name: "Affine", package: "affine", condition: .when(traits: ["Affine"])),
                .product(name: "Vector", package: "vector"),
                .product(name: "Finite", package: "finite"),
            ]
        ),
        .testTarget(
            name: "Point Tests",
            dependencies: [
                .target(name: "Point"),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Tagged"])),
                .product(name: "Affine", package: "affine", condition: .when(traits: ["Affine"])),
                .product(name: "Displacement", package: "displacement", condition: .when(traits: ["Affine"])),
                .product(name: "Coordinate", package: "coordinate", condition: .when(traits: ["Affine"])),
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
