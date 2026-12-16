// swift-tools-version: 6.2
import PackageDescription

// POC (APPS-1215): the redesigned app as a library inside the current app.
//
// The whole package is iOS 18 and Swift 6 with strict concurrency and MainActor by default,
// with no `@available` inside it. The host app (iOS 16, Swift 5) never imports it: it loads the
// dynamic library at runtime, behind one `if #available(iOS 18, *)` at startup, and talks to it
// through `NewExperienceEntry`, the only type with an Objective-C name.
let package = Package(
  name: "NewExperience",
  platforms: [.iOS(.v18)],
  products: [
    .library(name: "NewExperience", type: .dynamic, targets: ["NewExperience"])
  ],
  targets: [
    .target(
      name: "NewExperience",
      swiftSettings: [
        .swiftLanguageMode(.v6),
        .defaultIsolation(MainActor.self),
      ]
    ),
    .testTarget(
      name: "NewExperienceTests",
      dependencies: ["NewExperience"],
      swiftSettings: [.swiftLanguageMode(.v6)]
    ),
  ]
)
