// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_apns_only",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "flutter-apns-only", targets: ["flutter_apns_only"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "flutter_apns_only",
            dependencies: [
                "flutter_apns_only_objc",
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        ),
        // Objective-C helpers live in their own target because a SwiftPM target is single-language.
        .target(
            name: "flutter_apns_only_objc",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            cSettings: [
                .headerSearchPath("include/flutter_apns_only_objc")
            ]
        )
    ]
)
