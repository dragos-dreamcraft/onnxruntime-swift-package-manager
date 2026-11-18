> [!IMPORTANT]
> **Unofficial community mirror.** This is not affiliated with, endorsed by, or maintained by Microsoft.
>
> The upstream repository `github.com/microsoft/onnxruntime-swift-package-manager` started returning 404 on
> 2026-11-17, which broke Swift Package resolution for every app depending on it. This mirror restores it so
> existing projects keep building.
>
> **What is here:** the upstream git history, byte for byte. Every upstream commit hash and tag (`v1.15.0` to
> `1.24.2`) is unchanged, so an existing `Package.resolved` keeps working once the URL changes. The only addition
> is this notice, in a single commit on top of `main`.
>
> **Binaries:** the ONNX Runtime binaries are not stored in this repo. As upstream, `Package.swift` downloads the
> official Microsoft pod archives from `download.onnxruntime.ai`, pinned by SHA256 checksum, and SwiftPM refuses
> any archive that doesn't match. Before this mirror was published, the archives for tags `v1.18.0` and later
> were downloaded and checked against their pinned checksums. All matched.
>
> ### Switching to this mirror
>
> ```swift
> .package(url: "https://github.com/dragos-dreamcraft/onnxruntime-swift-package-manager", exact: "1.20.0")
> ```
>
> In Xcode: remove the old package and add this URL with the same version. Product names (`onnxruntime`,
> `onnxruntime_extensions`) and the module API (`ORTEnv`, `ORTSession`, ...) are identical.
>
> ### Verifying it yourself
>
> ```bash
> git clone https://github.com/dragos-dreamcraft/onnxruntime-swift-package-manager
> cd onnxruntime-swift-package-manager
> git rev-parse 1.20.0   # 12ce7374c86944e1f68f3a866d10105d8357f074, the same as upstream
> ```
>
> If Microsoft restores the original repository, switch back to it.

# Swift Package Manager for ONNX Runtime

A light-weight repository for providing [Swift Package Manager (SPM)](https://www.swift.org/package-manager/) support for [ONNXRuntime](https://github.com/microsoft/onnxruntime). The ONNX Runtime native package is included as a binary dependency of the SPM package.


SPM is the alternative to CocoaPods when desired platform to consume is mobile iOS.

## Note

The `objectivec/` directory is copied from the [ORT repo](https://github.com/microsoft/onnxruntime/tree/main/objectivec) and it's expected to match. It will be updated periodically/before release to merge new changes.

## Contributing

This project welcomes contributions and suggestions.  Most contributions require you to agree to a
Contributor License Agreement (CLA) declaring that you have the right to, and actually do, grant us
the rights to use your contribution. For details, visit https://cla.opensource.microsoft.com.

When you submit a pull request, a CLA bot will automatically determine whether you need to provide
a CLA and decorate the PR appropriately (e.g., status check, comment). Simply follow the instructions
provided by the bot. You will only need to do this once across all repos using our CLA.

This project has adopted the [Microsoft Open Source Code of Conduct](https://opensource.microsoft.com/codeofconduct/).
For more information see the [Code of Conduct FAQ](https://opensource.microsoft.com/codeofconduct/faq/) or
contact [opencode@microsoft.com](mailto:opencode@microsoft.com) with any additional questions or comments.

## Trademarks

This project may contain trademarks or logos for projects, products, or services. Authorized use of Microsoft 
trademarks or logos is subject to and must follow 
[Microsoft's Trademark & Brand Guidelines](https://www.microsoft.com/en-us/legal/intellectualproperty/trademarks/usage/general).
Use of Microsoft trademarks or logos in modified versions of this project must not cause confusion or imply Microsoft sponsorship.
Any use of third-party trademarks or logos are subject to those third-party's policies.
