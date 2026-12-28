// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Clicker",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(url: "https://github.com/SwiftDuet/SwiftDuet.git", from: "1.7.0", traits: [.defaults, "ApplePrivateAPIs"]),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        // The application's identity, which sd-cli bundle writes into AppIdentity.swift as Distribute.yaml's profile
        // says.
        .target(name: "SDBundlerMailbox"),
        .executableTarget(
            name: "Clicker",
            dependencies: [
                "SDBundlerMailbox",
                .product(name: "SwiftDuet", package: "SwiftDuet"),
            ],
            resources: [.copy("Frontend")],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .testTarget(
            name: "ClickerTests",
            dependencies: [
                "Clicker",
                .product(name: "SwiftDuetTesting", package: "SwiftDuet"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
            // Generates the members of TestPage for the application's windows.
            plugins: [.plugin(name: "SwiftDuetTestPagePlugin", package: "SwiftDuet")],
        ),
    ]
)
