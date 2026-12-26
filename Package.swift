// swift-tools-version: 6.0
import PackageDescription
// Throwaway: this branch only runs a network check in CI, so there's nothing to build. Never merged.
let package = Package(name: "open_router_cli", platforms: [.macOS(.v15)], targets: [.testTarget(name: "Probe", path: "Probe")])
