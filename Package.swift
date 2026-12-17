// swift-tools-version:6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Irradiance",
    products: [
        .library(
            name: "Irradiance",
            targets: ["Irradiance"])
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        // .package(url: /* package url */, from: "1.0.0"),
        .package(url: "https://github.com/mchapman87501/SolarPos.git", "0.1.0"..<"0.2.0")
    ],
    targets: [
        .target(
            name: "Irradiance",
            dependencies: ["SolarPos"]),
        .testTarget(
            name: "IrradianceTests",
            dependencies: ["Irradiance"])
    ]
)
