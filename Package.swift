// swift-tools-version: 6.3

import PackageDescription

let package = Package(
  name: "VectorKit",
  platforms: [
    .macOS(.v14)
  ],
  products: [
    .library(
      name: "VectorKit",
      targets: ["VectorKit"],
    )
  ],
  dependencies: [
    .package(url: "https://github.com/dvclmn/ToolKit", .upToNextMinor(from: "0.2.0"))
  ],
  targets: [
    .target(
      name: "VectorKit",
      dependencies: [
        // TODO: Consider light VectorKit wrapper for UnitPoint, so it's not
        // so tied to SwiftUI
        .product(name: "ViewTools", package: "ToolKit"),
        .product(name: "StringTools", package: "ToolKit"),
        .product(name: "ColourTools", package: "ToolKit")
      ],
    ),
    .testTarget(
      name: "VectorKitTests",
      dependencies: ["VectorKit"],
    ),
  ],
  swiftLanguageModes: [.v6],
)
