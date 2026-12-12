// swift-tools-version: 5.6
//   The swift-tools-version declares the minimum version of Swift required to build this package and MUST be the first
//   line of this file. 5.6 is required to support zip files for the binaryTarget.
//
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License.
//
// Self-hosted variant of ONNX Runtime 1.20.0 (tag 1.20.0-kido.1).
//
// Upstream's manifest fetched its binary from download.onnxruntime.ai, which stopped serving a valid TLS
// certificate in November 2026, and github.com/microsoft/onnxruntime-swift-package-manager returns 404.
// The binary target below is Microsoft's own static xcframework zip, unmodified, taken from the official
// NuGet package Microsoft.ML.OnnxRuntime 1.20.0 (entry runtimes/ios/native/onnxruntime.xcframework.zip)
// and committed to this repository as binaries/onnxruntime.xcframework.zip.
//
//   nupkg SHA-256: 36dbafacb1bc532e92d02371bd70582a61105872561fc9982314854d1c7ebf72
//   zip   SHA-256: d92cacf2ec95cddff5b4b87695b7772563cba0de6cfa28c81627ed2a8f9c399c
//
// The Objective-C bindings are upstream's 1.20.0 sources, unchanged. The onnxruntime_extensions product is
// dropped because its binary also lived on download.onnxruntime.ai.
//
//     .package(url: "https://github.com/dragos-dreamcraft/onnxruntime-swift-package-manager", exact: "1.20.0-kido.1")

import PackageDescription

let package = Package(
    name: "onnxruntime",
    platforms: [.iOS(.v13),
                .macOS(.v11)],
    products: [
        .library(name: "onnxruntime",
                 type: .static,
                 targets: ["OnnxRuntimeBindings"]),
    ],
    dependencies: [],
    targets: [
        .target(name: "OnnxRuntimeBindings",
                dependencies: ["onnxruntime"],
                path: "objectivec",
                exclude: ["ReadMe.md", "format_objc.sh", "test", "docs",
                            "ort_checkpoint.mm",
                            "ort_checkpoint_internal.h",
                            "ort_training_session_internal.h",
                            "ort_training_session.mm",
                            "include/ort_checkpoint.h",
                            "include/ort_training_session.h",
                            "include/onnxruntime_training.h"],
                cxxSettings: [
                    .define("SPM_BUILD"),
                ]),
        .testTarget(name: "OnnxRuntimeBindingsTests",
                    dependencies: ["OnnxRuntimeBindings"],
                    path: "swift/OnnxRuntimeBindingsTests",
                    resources: [
                        .copy("Resources/single_add.basic.ort")
                    ]),
        // SHA-256 of the zip: d92cacf2ec95cddff5b4b87695b7772563cba0de6cfa28c81627ed2a8f9c399c
        .binaryTarget(name: "onnxruntime",
                      path: "binaries/onnxruntime.xcframework.zip"),
    ],
    cxxLanguageStandard: .cxx17
)
