// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "LUKeychainAccess",
    platforms: [
        .iOS(.v12),
        .macOS(.v10_13)
    ],
    products: [
        .library(name: "LUKeychainAccess", targets: ["LUKeychainAccess"])
    ],
    targets: [
        .target(
            name: "LUKeychainAccess",
            path: "LUKeychainAccess",
            exclude: ["LUKeychainAccess-Prefix.pch"],
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("Security")]
        )
    ]
)
