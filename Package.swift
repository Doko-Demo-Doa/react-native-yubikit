// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected; see RNYubikit.podspec.
// The two React Native packages are resolved by the autolinker relative to
// build/generated/autolinking/libs/RNYubikit in the app.
let package = Package(
    name: "RNYubikit",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "RNYubikit", targets: ["RNYubikit"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
        .package(url: "https://github.com/Yubico/yubikit-ios.git", from: "4.7.0"),
    ],
    targets: [
        .target(
            name: "RNYubikit",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
                .product(name: "YubiKit", package: "yubikit-ios"),
            ],
            path: "ios",
            publicHeadersPath: ".",
            cSettings: [
                .headerSearchPath("."),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ],
            cxxSettings: [
                .headerSearchPath("."),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ],
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("UIKit"),
            ]
        ),
    ],
    cxxLanguageStandard: .cxx20
)
