// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MenubarPomo",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "MenubarPomo", targets: ["MenubarPomo"])
    ],
    targets: [
        .executableTarget(
            name: "MenubarPomo",
            path: "MenubarPomo/Sources/MenubarPomo",
            resources: [.process("Resources")]
        )
    ]
)
