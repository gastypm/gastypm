// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GlutenFreeMap",
    platforms: [
        .iOS("17.0")
    ],
    targets: [
        .executableTarget(
            name: "GlutenFreeMap",
            path: "Sources",
            resources: [
                .process("Info.plist")
            ]
        )
    ]
)
