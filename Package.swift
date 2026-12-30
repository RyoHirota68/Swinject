// swift-tools-version:6.0.0

import PackageDescription

let package = Package(
    name: "Swinject",
    platforms: [
        .macOS(.v10_13),
        .iOS(.v15),
        .tvOS(.v12),
        .watchOS(.v9),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "Swinject",
                 targets: ["Swinject"]),
    ],
    targets: [
        .target(name: "Swinject",
                path: "Sources"),
        .testTarget(name: "SwinjectTests",
                    dependencies: ["Swinject"],
                    // xcmutate measurement only: XCTMeasureOptions is not in XCTest on Linux
                    exclude: ["ContainerTests.Speed.swift"]),
    ],
    // xcmutate measurement only: the tests do not build in Swift 6 mode with Swift 6.4
    swiftLanguageModes: [.v5]
)
