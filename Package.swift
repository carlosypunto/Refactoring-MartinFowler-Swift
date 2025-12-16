// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "TheatricalPlayers",
    products: [
        .library(
            name: "TheatricalPlayers",
            targets: ["TheatricalPlayers"]
        ),
    ],
    targets: [
        .target(
            name: "TheatricalPlayers"
        ),
        .testTarget(
            name: "TheatricalPlayersTests",
            dependencies: ["TheatricalPlayers"]
        ),
    ]
)
