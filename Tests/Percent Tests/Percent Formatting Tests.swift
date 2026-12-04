import Foundation
import Percent
import Percent_Foundation_Integration
import Testing

enum `Percent Formatting Tests` {}

extension `Percent Formatting Tests` {
    @Suite struct `Percents format consistently in core and Foundation` {
        @Test func `Core descriptions preserve fractional percentages`() {
            #expect(Percent(25).description == "25%")
            #expect(Percent(12.5).description == "12.5%")
            #expect(Percent(-0.125).description == "-0.125%")
        }
        @Test func `Localized formatting uses the explicit Foundation integration`() {
            #expect(Percent(25).description(locale: Locale(identifier: "en_US")) == "25%")
        }
    }
}
