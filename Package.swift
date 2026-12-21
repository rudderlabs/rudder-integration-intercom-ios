// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "Rudder-Intercom",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(
            name: "Rudder-Intercom",
            targets: ["Rudder-Intercom"]),
    ],
    dependencies: [
        .package(name: "Intercom", url: "https://github.com/intercom/intercom-ios-sp", .upToNextMajor(from: "17.2.1")),
        .package(name: "Rudder", url: "https://github.com/rudderlabs/rudder-sdk-ios", .upToNextMajor(from: "1.20.0")),
    ],

    targets: [
        .target(
            name: "Rudder-Intercom",
            dependencies: [
                .product(name: "Intercom", package: "Intercom"),
                .product(name: "Rudder", package: "Rudder"),
            ],
            path: "Rudder-Intercom",
            sources: ["Classes/"],
            publicHeadersPath: "Classes/",
            cSettings: [
                .headerSearchPath("Classes/")
            ]
        ),
    ]
)
