// swift-tools-version: 5.9

import PackageDescription
import AppleProductTypes

let package = Package(
    name: "TooDooApp",
    platforms: [
        .iOS("17.0"),
        .macOS("14.0")
    ],
    products: [
        .iOSApplication(
            name: "TooDooApp",
            targets: ["AppModule"],
            bundleIdentifier: "com.mondalproducts.TooDooApp",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .checkmark),
            accentColor: .presetColor(.blue),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ],
            capabilities: [
                .locationWhenInUse(purposeString: "Used for location-based task reminders"),
                .locationAlwaysAndWhenInUse(purposeString: "Used for location-based task reminders"),
                .faceID(purposeString: "Used to lock the app")
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "."
        )
    ]
)
