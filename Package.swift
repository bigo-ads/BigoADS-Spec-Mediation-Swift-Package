// swift-tools-version:5.7

import PackageDescription

let package = Package(
    name: "BigoADSSpecMediation",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(name: "BigoADSAdMobAdapter", targets: ["BigoADSAdMobAdapter"]),
        .library(name: "BigoADSIronSourceAdapter", targets: ["BigoADSIronSourceAdapter"]),
        .library(name: "BigoADSMaxAdapter", targets: ["BigoADSMaxAdapter"]),
        .library(name: "BigoADSNewMaxAdapter", targets: ["BigoADSNewMaxAdapter"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/bigo-ads/BigoADS-Spec-Swift-Package.git",
            exact: "6.3.0"
        ),
    ],
    targets: [
        .target(
            name: "BigoADSAdMobAdapter",
            dependencies: [
                "bigo_ads_admob_adapter",
                .product(name: "BigoADS", package: "bigoads-spec-swift-package"),
            ]
        ),
        .target(
            name: "BigoADSIronSourceAdapter",
            dependencies: [
                "bigo_ads_ironsource_adapter",
                .product(name: "BigoADS", package: "bigoads-spec-swift-package"),
            ]
        ),
        .target(
            name: "BigoADSMaxAdapter",
            dependencies: [
                "bigo_ads_max_adapter",
                .product(name: "BigoADS", package: "bigoads-spec-swift-package"),
            ]
        ),
        .target(
            name: "BigoADSNewMaxAdapter",
            dependencies: [
                "bigo_ads_new_max_adapter",
                .product(name: "BigoADS", package: "bigoads-spec-swift-package"),
            ]
        ),
        .binaryTarget(
            name: "bigo_ads_admob_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo_ads_admob_adapter_spec_6.3.0.0_55.zip",
            checksum: "3325422f054aac7ac7682a4bbbdc080bbb2cbd48a749b066aa2c32b318127dbe"
        ),
        .binaryTarget(
            name: "bigo_ads_ironsource_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo-ads-ironsource-adapter_spec_6.3.0.0_55.zip",
            checksum: "562ef31ad6b032a2f67008f7789297ec359be5ae082e285a4329defa1232d8bf"
        ),
        .binaryTarget(
            name: "bigo_ads_max_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo_ads_max_adapter_spec_6.3.0.0_55.zip",
            checksum: "bfd5b6d4bded62668b2a4632008241a929f40ddd959ef08f415ce49ea373a279"
        ),
        .binaryTarget(
            name: "bigo_ads_new_max_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo_ads_new_max_adapter_spec_6.3.0.0_55.zip",
            checksum: "73d9080d3d71664e4fdde156b01a5905ecbe60c79ea9655e06b690cfee4525d1"
        ),
    ]
)
