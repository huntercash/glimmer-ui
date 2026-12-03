import SwiftUI
import XCTest
@testable import Glimmer

/// An app sets its brand once at launch, as the web does with --gl-primary; the button kinds follow.
final class BrandColourTests: XCTestCase {
    func testBrandColoursFollowTheTokens() {
        let original = (Tokens.primary, Tokens.secondary)
        defer { (Tokens.primary, Tokens.secondary) = original }

        Tokens.primary = Color(.sRGB, red: 194 / 255, green: 0, blue: 0)
        Tokens.secondary = .white
        guard case .glass(let primary) = GlimmerButtonStyle.Kind.primary,
              case .glass(let secondary) = GlimmerButtonStyle.Kind.secondary
        else { return XCTFail("primary and secondary are glass buttons") }
        XCTAssertEqual(primary, Tokens.primary)
        XCTAssertEqual(secondary, .white)
    }
}
