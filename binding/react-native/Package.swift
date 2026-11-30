// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "PorcupineReactNative",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "PorcupineReactNative",
            targets: ["PorcupineReactNative"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/Picovoice/porcupine.git",
            .exact(from: "4.0.0")
        )
    ],
    targets: [
        .target(
            name: "PorcupineReactNative",
            dependencies: [
                .product(
                    name: "Porcupine",
                    package: "porcupine"
                )
            ],
            path: "ios",
            exclude: [
                "Porcupine.m",
                "Porcupine.xcodeproj"
            ],
            sources: [
                "Porcupine.swift"
            ]
        )
    ]
)