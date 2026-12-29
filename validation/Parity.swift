import Foundation
import Testing
@testable import AssetKit
@Test func localProbe() async throws {
    let url = URL(fileURLWithPath: "/work/validation/Synthetic.xcassets")
    let car = try await XCAssetCompiler(deploymentTarget: "15.0").compile(catalog: url)
    try car.carData.write(to: url.deletingLastPathComponent().appendingPathComponent("probe.car"))
}
