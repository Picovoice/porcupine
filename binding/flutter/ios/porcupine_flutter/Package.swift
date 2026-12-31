// swift-tools-version:5.7
import PackageDescription
let package = Package(
    name: "Porcupine_flutter",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "porcupine-flutter",
            targets: ["porcupine_flutter"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Picovoice/porcupine.git", exact: "5.0.0")
    ],
    targets: [
        .target(
            name: "porcupine_flutter",
            dependencies: [
                .product(name: "porcupine", package: "porcupine")
            ],
            exclude: [
                "PorcupinePlugin.h",
                "PorcupinePlugin.m"
            ]
        )
    ]
)